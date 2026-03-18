#!/usr/bin/env python3

import rospy
from lift_comm.srv import LiftCall


def main():

    rospy.init_node("nav_module")

    rospy.wait_for_service("/lift/call")

    try:

        lift_call = rospy.ServiceProxy("/lift/call", LiftCall)

        response = lift_call(
            current_floor=1,
            target_floor=5,
            up=True
        )

        print("梯控回复:", response.roger)

    except rospy.ServiceException as e:

        print("调用失败:", e)


if __name__ == "__main__":
    main()