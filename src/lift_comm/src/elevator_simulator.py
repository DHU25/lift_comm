#!/usr/bin/env python3
# -*- coding: utf-8 -*-

"""
elevator_simulator.py

电梯仿真模拟器。
通过 /dev/ttyACM1 接收 lift_controller.py 发出的 RS485 报文，
根据 SMEC 协议解析并回复，模拟真实电梯行为。

用法：
    python3 elevator_simulator.py
"""

import serial
import threading
import time

STX = bytes([0xAA, 0x55])
ETX = bytes([0x03])

CMD_QUERY_STATUS   = 0x02
CMD_REGISTER_FLOOR = 0x03
CMD_DOOR_CONTROL   = 0x05
CMD_HEARTBEAT      = 0x06

RESP_QUERY_STATUS   = 0x82
RESP_REGISTER_FLOOR = 0x83
RESP_DOOR_CONTROL   = 0x85
RESP_HEARTBEAT      = 0x86

# 每层楼运行耗时（秒）
FLOOR_TRAVEL_TIME = 40.0
# 开门后自动关门时间（秒）
AUTO_CLOSE_TIME = 8.0


class ElevatorSimulator:

    def __init__(self, port="/dev/ttyACM1", baudrate=9600):
        self.ser = serial.Serial(
            port=port,
            baudrate=baudrate,
            bytesize=serial.EIGHTBITS,
            parity=serial.PARITY_EVEN,
            stopbits=serial.STOPBITS_ONE,
            timeout=0.01
        )

        self._lock = threading.Lock()
        self._door_timer = None
        self._moving = False

        # 电梯状态
        self.current_floor = 0x01   # 初始在1楼（显示码）
        self.target_floor = None
        self.running = False
        self.front_door_open = False
        self.rear_door_open = False
        self.comm_ok = True
        self.up_direction = False
        self.down_direction = False

        print(f"[仿真] 电梯模拟器启动，监听 {port}")
        print(f"[仿真] 初始状态: 1楼, 停止, 门关")

    # ===================== 协议层 =====================

    def _calc_checksum(self, bnk, nod, data):
        s = bnk + nod + len(data)
        for b in data:
            s += b
        s &= 0xFF
        return (~s + 1) & 0xFF

    def _build_response(self, bnk, nod, data):
        length = len(data)
        payload = bytes([bnk, nod, length]) + data
        checksum = self._calc_checksum(bnk, nod, data)
        return STX + payload + bytes([checksum]) + ETX

    def _parse_packet(self, raw):
        """解析一个完整的 SMEC 报文"""
        if len(raw) < 8:
            return None
        if not raw.startswith(STX):
            return None

        data_len = raw[4]
        expected_len = 2 + 1 + 1 + 1 + data_len + 1 + 1
        if len(raw) != expected_len:
            return None
        if raw[-1] != 0x03:
            return None

        bnk = raw[2]
        nod = raw[3]
        data = raw[5:5 + data_len]
        checksum = raw[5 + data_len]

        if checksum != self._calc_checksum(bnk, nod, data):
            print(f"[仿真] 校验和错误")
            return None

        return {'bnk': bnk, 'nod': nod, 'data': bytes(data)}

    # ===================== 命令处理 =====================

    def _handle_query(self, bnk, nod, robot_id):
        """处理 0x02 查询状态"""
        with self._lock:
            flags = 0
            if self.running:
                flags |= 0x20
            if self.rear_door_open:
                flags |= 0x10
            if self.front_door_open:
                flags |= 0x08
            if self.comm_ok:
                flags |= 0x04
            if self.down_direction:
                flags |= 0x02
            if self.up_direction:
                flags |= 0x01
            floor = self.current_floor

        data = bytes([RESP_QUERY_STATUS, robot_id, 0x00, floor & 0x7F, flags])
        print(f"  → 楼层:0x{floor:02X} 运行:{self.running} 前门:{self.front_door_open} 后门:{self.rear_door_open} 方向:up={self.up_direction} down={self.down_direction}")
        return self._build_response(bnk, nod, data)

    def _handle_register(self, bnk, nod, robot_id, req_data):
        """处理 0x03 楼层登记"""
        floor = req_data[3] & 0x7F
        door = "后门" if (req_data[3] >> 7) & 1 else "前门"
        print(f"  → 登记楼层: 0x{floor:02X} ({door})")

        # 启动电梯运行
        self._start_move_to(floor)

        # 回复登记成功（协议 TABLE 4: 3字节, D0=1表示成功）
        data = bytes([RESP_REGISTER_FLOOR, robot_id, 0x01])
        return self._build_response(bnk, nod, data)

    def _handle_door(self, bnk, nod, robot_id, req_data):
        """处理 0x05 门控制"""
        bits = req_data[2]

        with self._lock:
            if bits & 0x10:  # 前门开
                self.front_door_open = True
                print("  → 前门开门")
                self._reset_door_timer()
            if bits & 0x40:  # 前门关
                self.front_door_open = False
                print("  → 前门关门")
            if bits & 0x20:  # 后门开
                self.rear_door_open = True
                print("  → 后门开门")
                self._reset_door_timer()
            if bits & 0x80:  # 后门关
                self.rear_door_open = False
                print("  → 后门关门")

        # 回复当前状态（格式同查询状态，但命令字用0x85）
        return self._build_door_response(bnk, nod, robot_id)

    def _build_door_response(self, bnk, nod, robot_id):
        with self._lock:
            flags = 0
            if self.running:
                flags |= 0x20
            if self.rear_door_open:
                flags |= 0x10
            if self.front_door_open:
                flags |= 0x08
            if self.comm_ok:
                flags |= 0x04
            if self.down_direction:
                flags |= 0x02
            if self.up_direction:
                flags |= 0x01
            floor = self.current_floor

        data = bytes([RESP_DOOR_CONTROL, robot_id, 0x00, floor & 0x7F, flags])
        return self._build_response(bnk, nod, data)

    def _handle_heartbeat(self, bnk, nod, robot_id):
        """处理 0x06 心跳"""
        data = bytes([RESP_HEARTBEAT, robot_id, 0xFF])
        return self._build_response(bnk, nod, data)

    def _dispatch(self, pkt):
        """分发命令"""
        bnk = pkt['bnk']
        nod = pkt['nod']
        data = pkt['data']
        cmd = data[0]
        robot_id = data[1]

        print(f"[仿真] 收到命令: 0x{cmd:02X}  ID:0x{robot_id:02X}  数据:{data.hex()}")

        if cmd == CMD_QUERY_STATUS:
            return self._handle_query(bnk, nod, robot_id)
        elif cmd == CMD_REGISTER_FLOOR:
            return self._handle_register(bnk, nod, robot_id, data)
        elif cmd == CMD_DOOR_CONTROL:
            return self._handle_door(bnk, nod, robot_id, data)
        elif cmd == CMD_HEARTBEAT:
            return self._handle_heartbeat(bnk, nod, robot_id)
        else:
            print(f"[仿真] 未知命令: 0x{cmd:02X}")
            return None

    # ===================== 电梯运行模拟 =====================

    def _start_move_to(self, target):
        """启动电梯向目标楼层移动"""
        with self._lock:
            if target == self.current_floor and not self.running:
                # 已在目标楼层，直接开门
                self.front_door_open = True
                self._reset_door_timer()
                print(f"[仿真] 已在目标楼层 0x{target:02X}，直接开门")
                return

            self.target_floor = target
            if target > self.current_floor:
                self.up_direction = True
                self.down_direction = False
            elif target < self.current_floor:
                self.up_direction = False
                self.down_direction = True

            self.front_door_open = False
            self.rear_door_open = False
            self.running = True
            self._cancel_door_timer()

        if not self._moving:
            self._moving = True
            threading.Thread(target=self._move_loop, daemon=True).start()

    def _move_loop(self):
        """逐层移动仿真"""
        while True:
            with self._lock:
                if not self.running or self.target_floor is None:
                    break
                target = self.target_floor
                current = self.current_floor
                if current == target:
                    # 到达
                    self.running = False
                    self.up_direction = False
                    self.down_direction = False
                    self.front_door_open = True
                    print(f"[仿真] 到达目标楼层 0x{target:02X}，前门自动打开")
                    self._reset_door_timer()
                    break

            time.sleep(FLOOR_TRAVEL_TIME)

            with self._lock:
                if self.target_floor > self.current_floor:
                    self.current_floor += 1
                elif self.target_floor < self.current_floor:
                    self.current_floor -= 1
                print(f"[仿真] 经过楼层 0x{self.current_floor:02X}")

        self._moving = False

    def _reset_door_timer(self):
        """重置自动关门计时器（模拟 hodor 按住开门）"""
        self._cancel_door_timer()
        self._door_timer = threading.Timer(AUTO_CLOSE_TIME, self._auto_close)
        self._door_timer.daemon = True
        self._door_timer.start()

    def _cancel_door_timer(self):
        if self._door_timer:
            self._door_timer.cancel()
            self._door_timer = None

    def _auto_close(self):
        with self._lock:
            self.front_door_open = False
            self.rear_door_open = False
        print("[仿真] 门自动关闭（超时）")

    # ===================== 主循环 =====================

    def run(self):
        buf = bytearray()

        try:
            while True:
                # 读取串口数据
                if self.ser.in_waiting:
                    buf.extend(self.ser.read(self.ser.in_waiting))

                # 从缓冲区中提取完整报文
                while len(buf) >= 2:
                    # 找 STX
                    stx_idx = -1
                    for i in range(len(buf) - 1):
                        if buf[i] == 0xAA and buf[i + 1] == 0x55:
                            stx_idx = i
                            break

                    if stx_idx < 0:
                        buf.clear()
                        break

                    # 丢弃 STX 前的垃圾数据
                    if stx_idx > 0:
                        buf = buf[stx_idx:]

                    # 至少需要知道 data_len
                    if len(buf) < 5:
                        break

                    data_len = buf[4]
                    expected_len = 2 + 1 + 1 + 1 + data_len + 1 + 1

                    if len(buf) < expected_len:
                        break  # 数据不完整，等待更多

                    # 提取一个完整报文
                    raw = bytes(buf[:expected_len])
                    buf = buf[expected_len:]

                    # 解析并处理
                    pkt = self._parse_packet(raw)
                    if pkt:
                        resp = self._dispatch(pkt)
                        if resp:
                            self.ser.write(resp)
                            print(f"  ← 发送回复: {resp.hex()}\n")

                time.sleep(0.001)

        except KeyboardInterrupt:
            print("\n[仿真] 停止")
        finally:
            self.ser.close()


if __name__ == "__main__":
    sim = ElevatorSimulator()
    sim.run()
