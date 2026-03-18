;; Auto-generated. Do not edit!


(when (boundp 'lift_comm::LiftEnterPermission)
  (if (not (find-package "LIFT_COMM"))
    (make-package "LIFT_COMM"))
  (shadow 'LiftEnterPermission (find-package "LIFT_COMM")))
(unless (find-package "LIFT_COMM::LIFTENTERPERMISSION")
  (make-package "LIFT_COMM::LIFTENTERPERMISSION"))
(unless (find-package "LIFT_COMM::LIFTENTERPERMISSIONREQUEST")
  (make-package "LIFT_COMM::LIFTENTERPERMISSIONREQUEST"))
(unless (find-package "LIFT_COMM::LIFTENTERPERMISSIONRESPONSE")
  (make-package "LIFT_COMM::LIFTENTERPERMISSIONRESPONSE"))

(in-package "ROS")





(defclass lift_comm::LiftEnterPermissionRequest
  :super ros::object
  :slots (_can_enter ))

(defmethod lift_comm::LiftEnterPermissionRequest
  (:init
   (&key
    ((:can_enter __can_enter) nil)
    )
   (send-super :init)
   (setq _can_enter __can_enter)
   self)
  (:can_enter
   (&optional (__can_enter :null))
   (if (not (eq __can_enter :null)) (setq _can_enter __can_enter)) _can_enter)
  (:serialization-length
   ()
   (+
    ;; bool _can_enter
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _can_enter
       (if _can_enter (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _can_enter
     (setq _can_enter (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass lift_comm::LiftEnterPermissionResponse
  :super ros::object
  :slots (_roger ))

(defmethod lift_comm::LiftEnterPermissionResponse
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

(defclass lift_comm::LiftEnterPermission
  :super ros::object
  :slots ())

(setf (get lift_comm::LiftEnterPermission :md5sum-) "c59adb84441357144b3ced8b35753345")
(setf (get lift_comm::LiftEnterPermission :datatype-) "lift_comm/LiftEnterPermission")
(setf (get lift_comm::LiftEnterPermission :request) lift_comm::LiftEnterPermissionRequest)
(setf (get lift_comm::LiftEnterPermission :response) lift_comm::LiftEnterPermissionResponse)

(defmethod lift_comm::LiftEnterPermissionRequest
  (:response () (instance lift_comm::LiftEnterPermissionResponse :init)))

(setf (get lift_comm::LiftEnterPermissionRequest :md5sum-) "c59adb84441357144b3ced8b35753345")
(setf (get lift_comm::LiftEnterPermissionRequest :datatype-) "lift_comm/LiftEnterPermissionRequest")
(setf (get lift_comm::LiftEnterPermissionRequest :definition-)
      "# Request
bool can_enter
---
# Response
bool roger
")

(setf (get lift_comm::LiftEnterPermissionResponse :md5sum-) "c59adb84441357144b3ced8b35753345")
(setf (get lift_comm::LiftEnterPermissionResponse :datatype-) "lift_comm/LiftEnterPermissionResponse")
(setf (get lift_comm::LiftEnterPermissionResponse :definition-)
      "# Request
bool can_enter
---
# Response
bool roger
")



(provide :lift_comm/LiftEnterPermission "c59adb84441357144b3ced8b35753345")


