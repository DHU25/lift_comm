;; Auto-generated. Do not edit!


(when (boundp 'lift_comm::LiftCall)
  (if (not (find-package "LIFT_COMM"))
    (make-package "LIFT_COMM"))
  (shadow 'LiftCall (find-package "LIFT_COMM")))
(unless (find-package "LIFT_COMM::LIFTCALL")
  (make-package "LIFT_COMM::LIFTCALL"))
(unless (find-package "LIFT_COMM::LIFTCALLREQUEST")
  (make-package "LIFT_COMM::LIFTCALLREQUEST"))
(unless (find-package "LIFT_COMM::LIFTCALLRESPONSE")
  (make-package "LIFT_COMM::LIFTCALLRESPONSE"))

(in-package "ROS")





(defclass lift_comm::LiftCallRequest
  :super ros::object
  :slots (_target_floor ))

(defmethod lift_comm::LiftCallRequest
  (:init
   (&key
    ((:target_floor __target_floor) 0)
    )
   (send-super :init)
   (setq _target_floor (round __target_floor))
   self)
  (:target_floor
   (&optional __target_floor)
   (if __target_floor (setq _target_floor __target_floor)) _target_floor)
  (:serialization-length
   ()
   (+
    ;; uint8 _target_floor
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _target_floor
       (write-byte _target_floor s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _target_floor
     (setq _target_floor (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(defclass lift_comm::LiftCallResponse
  :super ros::object
  :slots (_success ))

(defmethod lift_comm::LiftCallResponse
  (:init
   (&key
    ((:success __success) nil)
    )
   (send-super :init)
   (setq _success __success)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass lift_comm::LiftCall
  :super ros::object
  :slots ())

(setf (get lift_comm::LiftCall :md5sum-) "30bf6a8ca886ec45ac61a2f15d6032bf")
(setf (get lift_comm::LiftCall :datatype-) "lift_comm/LiftCall")
(setf (get lift_comm::LiftCall :request) lift_comm::LiftCallRequest)
(setf (get lift_comm::LiftCall :response) lift_comm::LiftCallResponse)

(defmethod lift_comm::LiftCallRequest
  (:response () (instance lift_comm::LiftCallResponse :init)))

(setf (get lift_comm::LiftCallRequest :md5sum-) "30bf6a8ca886ec45ac61a2f15d6032bf")
(setf (get lift_comm::LiftCallRequest :datatype-) "lift_comm/LiftCallRequest")
(setf (get lift_comm::LiftCallRequest :definition-)
      "# Request
uint8 target_floor
---
# Response
bool success

")

(setf (get lift_comm::LiftCallResponse :md5sum-) "30bf6a8ca886ec45ac61a2f15d6032bf")
(setf (get lift_comm::LiftCallResponse :datatype-) "lift_comm/LiftCallResponse")
(setf (get lift_comm::LiftCallResponse :definition-)
      "# Request
uint8 target_floor
---
# Response
bool success

")



(provide :lift_comm/LiftCall "30bf6a8ca886ec45ac61a2f15d6032bf")


