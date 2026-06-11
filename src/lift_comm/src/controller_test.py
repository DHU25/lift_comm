#!/usr/bin/env python3
# -*- coding: utf-8 -*-

"""
controller_test.py


  sudo chmod 666 /dev/ttyACM1  加入当前用户读写权限（根据实际串口设备修改）



独立 GUI 测试工具 —— 通过 USB-RS485 直接与电梯通信。
不依赖 ROS，通过 tkinter 界面填写参数、发送指令，验证电梯响应。
"""

import sys
import os
import threading
import time
import tkinter as tk
from tkinter import ttk, scrolledtext
from queue import Queue, Empty

# ============ rospy mock：让 elevator_control.py 的日志不崩溃 ============
import logging

logging.basicConfig(level=logging.DEBUG)
_logger = logging.getLogger("elevator")


class _MockRospy:
    """最小 mock，拦截 rospy.log* 调用"""

    @staticmethod
    def loginfo(msg):
        _logger.info(msg)

    @staticmethod
    def logwarn(msg):
        _logger.warning(msg)

    @staticmethod
    def logerr(msg):
        _logger.error(msg)

    @staticmethod
    def logdebug(msg):
        _logger.debug(msg)

    @staticmethod
    def logwarn_throttle(rate, msg):
        _logger.warning(msg)

    @staticmethod
    def get_param(name, default):
        return default

    @staticmethod
    def init_node(name):
        pass

    @staticmethod
    def is_shutdown():
        return False


sys.modules["rospy"] = _MockRospy()

# ============ 导入 ElevatorControl ============
from elevator_control import ElevatorControl


# ============ GUI ============
class ElevatorTestGUI:

    def __init__(self, root: tk.Tk):
        self.root = root
        self.root.title("电梯 RS485 通信测试工具")
        self.root.geometry("720x700")
        self.root.resizable(True, True)

        self.elevator: ElevatorControl | None = None
        self._polling = False
        self._cmd_queue: Queue = Queue()
        self._cancel = threading.Event()
        self._busy = False

        self._build_ui()
        self._redirect_logging()
        self._start_worker()

    # ─────────────────── UI 构建 ───────────────────

    def _build_ui(self):
        pad = dict(padx=6, pady=3)

        # ---- 连接参数 ----
        conn = ttk.LabelFrame(self.root, text="连接参数")
        conn.pack(fill="x", **pad)

        row = 0
        ttk.Label(conn, text="串口:").grid(row=row, column=0, sticky="e", **pad)
        self.var_port = tk.StringVar(value="/dev/ttyACM1")
        ttk.Entry(conn, textvariable=self.var_port, width=20).grid(row=row, column=1, **pad)

        ttk.Label(conn, text="波特率:").grid(row=row, column=2, sticky="e", **pad)
        self.var_baud = tk.IntVar(value=9600)
        ttk.Entry(conn, textvariable=self.var_baud, width=10).grid(row=row, column=3, **pad)

        row += 1
        ttk.Label(conn, text="Robot ID:").grid(row=row, column=0, sticky="e", **pad)
        self.var_robot_id = tk.IntVar(value=1)
        ttk.Entry(conn, textvariable=self.var_robot_id, width=10).grid(row=row, column=1, sticky="w", **pad)

        ttk.Label(conn, text="BNK(群号):").grid(row=row, column=2, sticky="e", **pad)
        self.var_bnk = tk.IntVar(value=0)
        ttk.Entry(conn, textvariable=self.var_bnk, width=10).grid(row=row, column=3, sticky="w", **pad)

        ttk.Label(conn, text="NOD(梯号):").grid(row=row, column=4, sticky="e", **pad)
        self.var_nod = tk.IntVar(value=0)
        ttk.Entry(conn, textvariable=self.var_nod, width=10).grid(row=row, column=5, sticky="w", **pad)

        row += 1
        self.btn_connect = ttk.Button(conn, text="连接", command=self._toggle_connection)
        self.btn_connect.grid(row=row, column=0, columnspan=2, sticky="we", **pad)
        self.lbl_status = ttk.Label(conn, text="未连接", foreground="red")
        self.lbl_status.grid(row=row, column=2, columnspan=2, sticky="w", **pad)
        self.lbl_busy = ttk.Label(conn, text="", foreground="orange")
        self.lbl_busy.grid(row=row, column=4, columnspan=2, sticky="w", **pad)

        # ---- 指令区 ----
        cmds = ttk.LabelFrame(self.root, text="指令")
        cmds.pack(fill="x", **pad)

        # -- 状态查询 --
        self.btn_query = ttk.Button(cmds, text="查询电梯状态", command=self._cmd_query)
        self.btn_query.grid(row=0, column=0, sticky="we", **pad)
        self.btn_heartbeat = ttk.Button(cmds, text="发送心跳", command=self._cmd_heartbeat)
        self.btn_heartbeat.grid(row=0, column=1, sticky="we", **pad)

        # -- 中断按钮 --
        self.btn_cancel = ttk.Button(cmds, text="中断当前操作", command=self._cancel_current)
        self.btn_cancel.grid(row=0, column=2, columnspan=2, sticky="we", **pad)

        # -- 呼梯 --
        ttk.Label(cmds, text="目标楼层:").grid(row=1, column=0, sticky="e", **pad)
        self.var_floor = tk.IntVar(value=1)
        ttk.Spinbox(cmds, from_=0, to=127, textvariable=self.var_floor, width=5).grid(row=1, column=1, sticky="w", **pad)

        self.var_front = tk.BooleanVar(value=True)
        ttk.Radiobutton(cmds, text="前门", variable=self.var_front, value=True).grid(row=1, column=2, **pad)
        ttk.Radiobutton(cmds, text="后门", variable=self.var_front, value=False).grid(row=1, column=3, **pad)
        self.btn_register = ttk.Button(cmds, text="呼梯登记", command=self._cmd_register)
        self.btn_register.grid(row=1, column=4, sticky="we", **pad)

        # -- 开关门 --
        ttk.Label(cmds, text="前门:").grid(row=2, column=0, sticky="e", **pad)
        ttk.Button(cmds, text="开门", command=lambda: self._cmd_door("front", True)).grid(row=2, column=1, sticky="we", **pad)
        ttk.Button(cmds, text="关门", command=lambda: self._cmd_door("front", False)).grid(row=2, column=2, sticky="we", **pad)

        ttk.Label(cmds, text="后门:").grid(row=3, column=0, sticky="e", **pad)
        ttk.Button(cmds, text="开门", command=lambda: self._cmd_door("rear", True)).grid(row=3, column=1, sticky="we", **pad)
        ttk.Button(cmds, text="关门", command=lambda: self._cmd_door("rear", False)).grid(row=3, column=2, sticky="we", **pad)

        # -- 轮询 --
        self.var_auto_poll = tk.BooleanVar(value=False)
        ttk.Checkbutton(cmds, text="自动轮询状态 (2s)", variable=self.var_auto_poll, command=self._toggle_poll).grid(
            row=3, column=3, columnspan=2, sticky="w", **pad)

        # ---- 日志 ----
        log_frame = ttk.LabelFrame(self.root, text="日志")
        log_frame.pack(fill="both", expand=True, **pad)

        self.txt_log = scrolledtext.ScrolledText(log_frame, state="disabled", font=("Consolas", 9))
        self.txt_log.pack(fill="both", expand=True)
        ttk.Button(log_frame, text="清空日志", command=self._clear_log).pack(anchor="e", **pad)

    # ─────────────────── 日志重定向 ───────────────────

    def _redirect_logging(self):
        class _TextHandler(logging.Handler):
            def __init__(self, widget: tk.Text):
                super().__init__()
                self.widget = widget

            def emit(self, record: logging.LogRecord):
                msg = self.format(record)
                self.widget.after(0, self._append, msg + "\n")

            def _append(self, text: str):
                self.widget.config(state="normal")
                self.widget.insert("end", text)
                self.widget.see("end")
                self.widget.config(state="disabled")

        handler = _TextHandler(self.txt_log)
        handler.setFormatter(logging.Formatter("%(asctime)s [%(levelname)s] %(message)s", datefmt="%H:%M:%S"))
        _logger.addHandler(handler)

    def _log(self, msg: str):
        _logger.info(msg)

    def _clear_log(self):
        self.txt_log.config(state="normal")
        self.txt_log.delete("1.0", "end")
        self.txt_log.config(state="disabled")

    # ─────────────────── 命令队列 + Worker ───────────────────

    def _start_worker(self):
        threading.Thread(target=self._worker_loop, daemon=True).start()

    def _worker_loop(self):
        while True:
            try:
                func, label = self._cmd_queue.get(timeout=0.5)
            except Empty:
                continue

            self._busy = True
            self._cancel.clear()
            self.root.after(0, self.lbl_busy.config, {"text": f"执行中: {label}"})

            try:
                func()
            except Exception as e:
                self._log(f"执行异常: {e}")
            finally:
                self._busy = False
                self.root.after(0, self.lbl_busy.config, {"text": ""})

    def _cancel_current(self):
        """中断当前操作（GUI线程调用，不做任何阻塞操作）"""
        # 1. 清空排队中的命令（纯内存操作，不会阻塞）
        cleared = 0
        while not self._cmd_queue.empty():
            try:
                self._cmd_queue.get_nowait()
                cleared += 1
            except Empty:
                break

        # 2. 停止自动轮询
        self._polling = False
        self.var_auto_poll.set(False)

        # 3. 设置取消标志
        self._cancel.set()
        self.lbl_busy.config(text="")

        self._log(f"已请求中断 (丢弃 {cleared} 条排队指令，正在打断串口读取...)")

        # 4. 关闭+重开串口全放后台线程，避免 GUI 卡死
        if self.elevator is not None:
            threading.Thread(target=self._do_cancel_serial, daemon=True).start()

    def _do_cancel_serial(self):
        """后台线程：关闭串口打断阻塞读取，再重开"""
        if self.elevator is None:
            return
        try:
            self.elevator.ser.close()
        except Exception:
            pass
        time.sleep(0.5)
        try:
            if not self.elevator.ser.is_open:
                self.elevator.ser.open()
                self._log("串口已重新打开，可继续操作")
        except Exception as e:
            self._log(f"串口重新打开失败: {e}")
            self.root.after(0, self._set_disconnected)

    def _set_disconnected(self):
        self.elevator = None
        self.btn_connect.config(text="连接")
        self.lbl_status.config(text="未连接", foreground="red")

    # ─────────────────── 连接管理 ───────────────────

    def _toggle_connection(self):
        if self.elevator is not None:
            self._polling = False
            self.var_auto_poll.set(False)
            self.elevator.close()
            self.elevator = None
            self.btn_connect.config(text="连接")
            self.lbl_status.config(text="未连接", foreground="red")
            self._log("串口已关闭")
        else:
            try:
                self.elevator = ElevatorControl(
                    port=self.var_port.get(),
                    baudrate=self.var_baud.get(),
                    robot_id=self.var_robot_id.get(),
                    default_bnk=self.var_bnk.get(),
                    default_nod=self.var_nod.get(),
                )
                self.btn_connect.config(text="断开")
                self.lbl_status.config(text="已连接", foreground="green")
                self._log("串口连接成功")
            except Exception as e:
                self._log(f"连接失败: {e}")

    # ─────────────────── 指令 ───────────────────

    def _ensure_connected(self) -> bool:
        if self.elevator is None:
            self._log("请先连接串口！")
            return False
        return True

    def _cmd_query(self):
        if not self._ensure_connected():
            return
        self._cmd_queue.put((self._do_query, "查询状态"))

    def _do_query(self):
        if self._cancel.is_set():
            return
        self._log(">>> 查询电梯状态")
        status = self.elevator.query_status()
        if self._cancel.is_set():
            self._log("<<< 查询已中断")
            return
        if status is None:
            self._log("<<< 查询失败（无响应 / 超时）")
        else:
            floor, running, rear, front, comm, down, up = status
            if running:
                direction = "上行" if up and not down else "下行" if down and not up else "未知"
            else:
                direction = "静止"
            self._log(f"<<< 楼层=0x{floor:02X}  运行={running}  前门={front}  后门={rear}  "
                      f"通信={comm}  方向={direction}  (up={up} down={down})")

    def _cmd_heartbeat(self):
        if not self._ensure_connected():
            return
        self._cmd_queue.put((self._do_heartbeat, "心跳"))

    def _do_heartbeat(self):
        if self._cancel.is_set():
            return
        self._log(">>> 发送心跳")
        ok = self.elevator.heartbeat()
        if self._cancel.is_set():
            self._log("<<< 心跳已中断")
            return
        self._log(f"<<< 心跳 {'成功' if ok else '失败'}")

    def _cmd_register(self):
        if not self._ensure_connected():
            return
        floor = self.var_floor.get()
        front = self.var_front.get()
        self._cmd_queue.put((lambda: self._do_register(floor, front), f"呼梯 楼层={floor}"))

    def _do_register(self, floor: int, front: bool):
        if self._cancel.is_set():
            return
        door = "前门" if front else "后门"
        self._log(f">>> 呼梯登记: 楼层={floor}  {door}")
        ok = self.elevator.register_floor(floor, front=front)
        if self._cancel.is_set():
            self._log("<<< 呼梯已中断")
            return
        self._log(f"<<< 呼梯 {'成功' if ok else '失败'}")

    def _cmd_door(self, which: str, open_it: bool):
        if not self._ensure_connected():
            return
        action = "开门" if open_it else "关门"
        self._cmd_queue.put((lambda: self._do_door(which, open_it), f"{which}门{action}"))

    def _do_door(self, which: str, open_it: bool):
        if self._cancel.is_set():
            return
        action = "开门" if open_it else "关门"
        self._log(f">>> {which}门{action}")
        if which == "front":
            result = self.elevator.control_front_door(open_it)
        else:
            result = self.elevator.control_rear_door(open_it)

        if self._cancel.is_set():
            self._log(f"<<< {which}门{action}已中断")
            return
        if result is None:
            self._log(f"<<< {which}门{action}失败（无响应）")
        else:
            floor, running, rear, front, comm, down, up = result
            self._log(f"<<< {which}门{action}成功  楼层=0x{floor:02X}  前门={front}  后门={rear}")

    # ─────────────────── 自动轮询 ───────────────────

    def _toggle_poll(self):
        if self.var_auto_poll.get():
            self._polling = True
            threading.Thread(target=self._poll_loop, daemon=True).start()
        else:
            self._polling = False

    def _poll_loop(self):
        while self._polling:
            if self.elevator is None:
                break
            if not self._busy:
                self._cmd_queue.put((self._do_query, "轮询查询"))
            time.sleep(2)
        self._polling = False


if __name__ == "__main__":
    root = tk.Tk()
    app = ElevatorTestGUI(root)
    root.protocol("WM_DELETE_WINDOW", lambda: (
        setattr(app, '_polling', False),
        app.elevator and app.elevator.close(),
        root.destroy(),
    ))
    root.mainloop()
