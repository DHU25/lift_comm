#!/usr/bin/env python3

"""
nav_clienttest.py

模拟导航端调用梯控的 3 个服务，用于测试。
"""

import rospy
from lift_comm.srv import LiftCall, StateInquiry, Hodor


def main():
    rospy.init_node("nav_test")

    rospy.wait_for_service("/lift/call")
    rospy.wait_for_service("/lift/state_inquiry")
    rospy.wait_for_service("/lift/hodor")

    lift_call = rospy.ServiceProxy("/lift/call", LiftCall)
    state_inquiry = rospy.ServiceProxy("/lift/state_inquiry", StateInquiry)
    hodor = rospy.ServiceProxy("/lift/hodor", Hodor)

    try:
        # 1. 呼梯
        resp = lift_call(target_floor=3)
        print(f"[呼梯] success={resp.success}")

        # 2. 查询状态
        resp = state_inquiry(state_inquiry=True)
        print(f"[状态查询] 门开={resp.door_open}  楼层={resp.current_floor}  方向={resp.up_down_state}")

        # 3. 按开门
        resp = hodor(hodor=True)
        print(f"[开门] success={resp.success}")

    except rospy.ServiceException as e:
        print(f"调用失败: {e}")


if __name__ == "__main__":
    main()
