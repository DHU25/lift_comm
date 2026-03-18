#!/usr/bin/env python3

import rospy
from lift_comm.srv import LiftCall, LiftCallResponse


def handle_lift_call(req):

    rospy.loginfo("收到导航模块呼叫电梯请求")

    rospy.loginfo("当前楼层: %d", req.current_floor)
    rospy.loginfo("目标楼层: %d", req.target_floor)
    rospy.loginfo("方向: %s", req.up)

    return LiftCallResponse(
        roger=True
    )


def main():

    rospy.init_node("lift_controller")

    rospy.Service(
        "/lift/call",
        LiftCall,
        handle_lift_call
    )

    rospy.loginfo("梯控模块启动")

    rospy.spin()


if __name__ == "__main__":
    main()