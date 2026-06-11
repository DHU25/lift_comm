#!/usr/bin/env python3

"""
lift_servertest.py

模拟梯控服务端（不需要串口硬件），用于测试导航端的调用。
"""

import rospy
from lift_comm.srv import LiftCall, LiftCallResponse
from lift_comm.srv import StateInquiry, StateInquiryResponse
from lift_comm.srv import Hodor, HodorResponse


def handle_lift_call(req):
    rospy.loginfo(f"收到呼梯请求: 目标楼层 {req.target_floor}")
    return LiftCallResponse(success=True)


def handle_state_inquiry(req):
    rospy.loginfo("收到状态查询请求")
    return StateInquiryResponse(
        door_open=True,
        current_floor=3,
        up_down_state=1
    )


def handle_hodor(req):
    rospy.loginfo("收到开门请求")
    return HodorResponse(success=True)


def main():
    rospy.init_node("lift_controller_test")

    rospy.Service("/lift/call", LiftCall, handle_lift_call)
    rospy.Service("/lift/state_inquiry", StateInquiry, handle_state_inquiry)
    rospy.Service("/lift/hodor", Hodor, handle_hodor)

    rospy.loginfo("梯控测试服务端已启动")
    rospy.spin()


if __name__ == "__main__":
    main()
