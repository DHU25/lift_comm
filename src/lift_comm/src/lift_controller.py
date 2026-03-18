#!/usr/bin/env python3
# -*- coding: utf-8 -*-

"""
lift_controller.py

电梯控制器主模块（基于实际 ElevatorControl RS485 通信）
- 接收导航的呼梯请求
- 通过485控制电梯
- 监听电梯状态并通知导航允许进入/离开
"""

import rospy
import threading
import time
from typing import Optional
from lift_comm.srv import LiftCall, LiftCallResponse
from lift_comm.srv import LiftEnterPermission
from lift_comm.srv import LiftEntered, LiftEnteredResponse
from lift_comm.srv import LiftExitPermission
from lift_comm.srv import LiftLeft, LiftLeftResponse
from enum import Enum
from elevator_control import ElevatorControl



class LiftState(Enum):
    IDLE = 0                 # 空闲（未呼梯）
    ARRIVED_WAIT_ENTER = 1  # 到达起始层，等待进入
    ENTERED = 2             # 已进入电梯
    ARRIVED_WAIT_EXIT = 3   # 到达目标层，等待离开


    

class LiftController:

    def __init__(self):
        rospy.init_node("lift_controller")

        # ====== 状态变量 ======
        self.current_floor = None
        self.target_floor = None
        self.up = None
        self.lift_called = False
        self.robot_entered = False

        self.exit_notified = False #通知导航可以离开电梯
        self.enter_notified = False #通知导航可以进电梯


        self.last_floor_code = None

        # ====== 485通信模块 ======
        try:
            self.elevator = ElevatorControl(
                port=rospy.get_param("~port", "/dev/ttyUSB0"),
                baudrate=rospy.get_param("~baudrate", 9600),
                robot_id=rospy.get_param("~robot_id", 1),
                default_bnk=rospy.get_param("~bnk", 0),
                default_nod=rospy.get_param("~nod", 0)
            )
            rospy.loginfo("电梯通信模块初始化成功")
        except Exception as e:
            rospy.logerr(f"电梯通信模块初始化失败: {e}")
            raise

        # ====== ROS Service Server ======
        rospy.Service("/lift/call", LiftCall, self.handle_call)
        rospy.Service("/lift/entered", LiftEntered, self.handle_entered)
        rospy.Service("/lift/left", LiftLeft, self.handle_left)

        # ====== ROS Service Client ======
        rospy.loginfo("等待导航服务上线...")
        rospy.wait_for_service("/lift/enter_permission")
        rospy.wait_for_service("/lift/exit_permission")
        self.enter_permission_client = rospy.ServiceProxy("/lift/enter_permission", LiftEnterPermission)
        self.exit_permission_client = rospy.ServiceProxy("/lift/exit_permission", LiftExitPermission)

        # ====== 485状态监听线程 ======
        threading.Thread(target=self.lift_status_listener, daemon=True).start()

        rospy.loginfo("====== 梯控节点启动完成 ======")

    # ===============================
    # Service: /lift/call
    # ===============================
    def handle_call(self, req):

        self.exit_notified = False
        self.enter_notified = False # 初始化通知状态

        rospy.loginfo(f"收到导航呼梯请求: 当前楼层 {req.current_floor} → 目标楼层 {req.target_floor}")
        self.current_floor = req.current_floor
        self.target_floor = req.target_floor
        self.up = req.up

        success = self.elevator.register_floor(self.current_floor, front=True)
        if success:
            rospy.loginfo("【485】呼梯命令发送成功")
            self.lift_called = True
        else:
            rospy.logerr("【485】呼梯命令发送失败")

        return LiftCallResponse(success)

    # ===============================
    # Service: /lift/entered
    # ===============================
    def handle_entered(self, req):
        rospy.loginfo("机器人已进入电梯")
        self.robot_entered = True

        # 登记目标楼层
        success = self.elevator.register_floor(self.target_floor, front=True)
        if success:
            rospy.loginfo("【485】目标楼层登记成功")
        else:
            rospy.logerr("【485】目标楼层登记失败")

        return LiftEnteredResponse(success)

    # ===============================
    # Service: /lift/left
    # ===============================
    def handle_left(self, req):
        rospy.loginfo("机器人已离开电梯")
        # 释放控制（停止开门/保持门打开即可）或者立即执行关门
        self.lift_called = False
        self.robot_entered = False
        return LiftLeftResponse(True)

    def determine_state(self, floor_code, running):
        if running:
            return None  # 运行中不判断状态

        current_code = self._floor_to_code(self.current_floor)
        target_code = self._floor_to_code(self.target_floor)

        # ===== 在当前楼层 =====
        if floor_code == current_code:
            if self.lift_called and not self.robot_entered:
                return LiftState.ARRIVED_WAIT_ENTER

            if self.lift_called and self.robot_entered:
                return LiftState.ENTERED

        # ===== 在目标楼层 =====
        if floor_code == target_code:
            if self.lift_called and self.robot_entered:
                return LiftState.ARRIVED_WAIT_EXIT

            if not self.lift_called and not self.robot_entered:
                return LiftState.IDLE

        return None

    def handle_state(self, state, front_open):
        if state == LiftState.ARRIVED_WAIT_ENTER:
            rospy.loginfo("状态：到达起始层，等待进入")

            self.open_front_door()

            if front_open and not self.enter_notified:
                success = self.notify_enter_permission()
                if success:
                    self.enter_notified = True

        elif state == LiftState.ENTERED:
            rospy.loginfo("状态：机器人已进入，等待运行")

            self.close_front_door() #关门指令后是否需要等待其他指令?再让电梯移动？
            self.elevator.register_floor(self.target_floor, front=True) #重新登记当前楼层，触发电梯移动
            

        elif state == LiftState.ARRIVED_WAIT_EXIT:
            rospy.loginfo("状态：到达目标层，等待离开")

            self.open_front_door()

            if front_open and not self.exit_notified:
                success = self.notify_exit_permission()
                if success:
                    self.exit_notified = True

        elif state == LiftState.IDLE:
            rospy.loginfo("状态：空闲")

    # ===============================
    # 485监听线程
    # ===============================
    def lift_status_listener(self):
        while not rospy.is_shutdown():
            status = self.read_lift_status_485()
            if status is None:
                time.sleep(0.5)
                continue

            floor_code, running, rear_open, front_open, comm_ok, down_valid, up_valid = status

            if not comm_ok:
                rospy.logwarn_throttle(30, "【485】电梯通信异常")
                time.sleep(0.5)
                continue

            # 更新楼层
            if self.last_floor_code != floor_code:
                self.last_floor_code = floor_code
                rospy.loginfo(f"【485】当前楼层码: 0x{floor_code:02X}")

            # 在电梯停止时才判断状态
            if not running:
                state = self.determine_state(floor_code, running)

                if state:
                    self.handle_state(state, front_open)

            time.sleep(0.5)

    # ===============================
    # 通知导航
    # ===============================
    def notify_enter_permission(self):
        try:
            resp=self.enter_permission_client(True)
            if resp.roger:
                rospy.loginfo("导航已收到进入电梯的信号")
                return True
            else:                
                rospy.logwarn("导航未确认进入电梯的信号")
                return False
        except Exception as e:
            rospy.logerr(f"通知进入失败: {e}")
            return False

    def notify_exit_permission(self):
        try:
            resp = self.exit_permission_client(True)

            if resp.roger:
                rospy.loginfo("导航已收到离开电梯的信号")
                return True
            else:
                rospy.logwarn("导航未确认离开电梯的信号")
                return False
        except Exception as e:
            rospy.logerr(f"通知离开失败: {e}")
            return False

    # ===============================
    # 查询电梯状态
    # ===============================
    def read_lift_status_485(self) -> Optional[tuple]:
        """返回 _parse_elevator_status 解析后的状态 tuple"""
        return self.elevator.query_status()

    @staticmethod
    def _floor_to_code(floor: int) -> int:
        """楼层号转楼层码"""
        return floor & 0xFF

    # ===============================
    # 前后门控制接口
    # ===============================
    def open_front_door(self):
        return self.elevator.control_front_door(True)

    def close_front_door(self):
        return self.elevator.control_front_door(False)

    def open_rear_door(self):
        return self.elevator.control_rear_door(True)

    def close_rear_door(self):
        return self.elevator.control_rear_door(False)


# ======================================
if __name__ == "__main__":
    LiftController()
    rospy.spin()