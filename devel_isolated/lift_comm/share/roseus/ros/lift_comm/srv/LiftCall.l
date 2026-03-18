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
  :slots (_up _target_floor _current_floor ))

(defmethod lift_comm::LiftCallRequest
  (:init
   (&key
    ((:up __up) nil)
    ((:target_floor __target_floor) 0)
    ((:current_floor __current_floor) 0)
    )
   (send-super :init)
   (setq _up __up)
   (setq _target_floor (round __target_floor))
   (setq _current_floor (round __current_floor))
   self)
  (:up
   (&optional (__up :null))
   (if (not (eq __up :null)) (setq _up __up)) _up)
  (:target_floor
   (&optional __target_floor)
   (if __target_floor (setq _target_floor __target_floor)) _target_floor)
  (:current_floor
   (&optional __current_floor)
   (if __current_floor (setq _current_floor __current_floor)) _current_floor)
  (:serialization-length
   ()
   (+
    ;; bool _up
    1
    ;; uint8 _target_floor
    1
    ;; uint8 _current_floor
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _up
       (if _up (write-byte -1 s) (write-byte 0 s))
     ;; uint8 _target_floor
       (write-byte _target_floor s)
     ;; uint8 _current_floor
       (write-byte _current_floor s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _up
     (setq _up (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; uint8 _target_floor
     (setq _target_floor (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _current_floor
     (setq _current_floor (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(defclass lift_comm::LiftCallResponse
  :super ros::object
  :slots (_roger ))

(defmethod lift_comm::LiftCallResponse
  (:init
   (&key
    ((:roger __roger) nil)
    )
   (send-super :init)
   (setq _roger __roger)
   self)
  (:roger
   (&optional (__roger :null))
   (if (not (eq __roger :null)) (setq _roger __roger)) _roger)
  (:serialization-length
   ()
   (+
    ;; bool _roger
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _roger
       (if _roger (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _roger
     (setq _roger (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass lift_comm::LiftCall
  :super ros::object
  :slots ())

(setf (get lift_comm::LiftCall :md5sum-) "bcfa274779fd2ca958e7af2ca3a9235e")
(setf (get lift_comm::LiftCall :datatype-) "lift_comm/LiftCall")
(setf (get lift_comm::LiftCall :request) lift_comm::LiftCallRequest)
(setf (get lift_comm::LiftCall :response) lift_comm::LiftCallResponse)

(defmethod lift_comm::LiftCallRequest
  (:response () (instance lift_comm::LiftCallResponse :init)))

(setf (get lift_comm::LiftCallRequest :md5sum-) "bcfa274779fd2ca958e7af2ca3a9235e")
(setf (get lift_comm::LiftCallRequest :datatype-) "lift_comm/LiftCallRequest")
(setf (get lift_comm::LiftCallRequest :definition-)
      "# Request
bool up
uint8 target_floor
uint8 current_floor
---
# Response
bool roger
")

(setf (get lift_comm::LiftCallResponse :md5sum-) "bcfa274779fd2ca958e7af2ca3a9235e")
(setf (get lift_comm::LiftCallResponse :datatype-) "lift_comm/LiftCallResponse")
(setf (get lift_comm::LiftCallResponse :definition-)
      "# Request
bool up
uint8 target_floor
uint8 current_floor
---
# Response
bool roger
")



(provide :lift_comm/LiftCall "bcfa274779fd2ca958e7af2ca3a9235e")


