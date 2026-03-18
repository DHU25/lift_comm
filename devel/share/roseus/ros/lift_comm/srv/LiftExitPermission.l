;; Auto-generated. Do not edit!


(when (boundp 'lift_comm::LiftExitPermission)
  (if (not (find-package "LIFT_COMM"))
    (make-package "LIFT_COMM"))
  (shadow 'LiftExitPermission (find-package "LIFT_COMM")))
(unless (find-package "LIFT_COMM::LIFTEXITPERMISSION")
  (make-package "LIFT_COMM::LIFTEXITPERMISSION"))
(unless (find-package "LIFT_COMM::LIFTEXITPERMISSIONREQUEST")
  (make-package "LIFT_COMM::LIFTEXITPERMISSIONREQUEST"))
(unless (find-package "LIFT_COMM::LIFTEXITPERMISSIONRESPONSE")
  (make-package "LIFT_COMM::LIFTEXITPERMISSIONRESPONSE"))

(in-package "ROS")





(defclass lift_comm::LiftExitPermissionRequest
  :super ros::object
  :slots (_can_exit ))

(defmethod lift_comm::LiftExitPermissionRequest
  (:init
   (&key
    ((:can_exit __can_exit) nil)
    )
   (send-super :init)
   (setq _can_exit __can_exit)
   self)
  (:can_exit
   (&optional (__can_exit :null))
   (if (not (eq __can_exit :null)) (setq _can_exit __can_exit)) _can_exit)
  (:serialization-length
   ()
   (+
    ;; bool _can_exit
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _can_exit
       (if _can_exit (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _can_exit
     (setq _can_exit (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass lift_comm::LiftExitPermissionResponse
  :super ros::object
  :slots (_roger ))

(defmethod lift_comm::LiftExitPermissionResponse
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

(defclass lift_comm::LiftExitPermission
  :super ros::object
  :slots ())

(setf (get lift_comm::LiftExitPermission :md5sum-) "56368a6b9e6fde17fe6e080ac481ad02")
(setf (get lift_comm::LiftExitPermission :datatype-) "lift_comm/LiftExitPermission")
(setf (get lift_comm::LiftExitPermission :request) lift_comm::LiftExitPermissionRequest)
(setf (get lift_comm::LiftExitPermission :response) lift_comm::LiftExitPermissionResponse)

(defmethod lift_comm::LiftExitPermissionRequest
  (:response () (instance lift_comm::LiftExitPermissionResponse :init)))

(setf (get lift_comm::LiftExitPermissionRequest :md5sum-) "56368a6b9e6fde17fe6e080ac481ad02")
(setf (get lift_comm::LiftExitPermissionRequest :datatype-) "lift_comm/LiftExitPermissionRequest")
(setf (get lift_comm::LiftExitPermissionRequest :definition-)
      "# Request
bool can_exit
---
# Response
bool roger

")

(setf (get lift_comm::LiftExitPermissionResponse :md5sum-) "56368a6b9e6fde17fe6e080ac481ad02")
(setf (get lift_comm::LiftExitPermissionResponse :datatype-) "lift_comm/LiftExitPermissionResponse")
(setf (get lift_comm::LiftExitPermissionResponse :definition-)
      "# Request
bool can_exit
---
# Response
bool roger

")



(provide :lift_comm/LiftExitPermission "56368a6b9e6fde17fe6e080ac481ad02")


