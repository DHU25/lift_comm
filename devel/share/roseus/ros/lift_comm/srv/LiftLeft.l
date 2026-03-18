;; Auto-generated. Do not edit!


(when (boundp 'lift_comm::LiftLeft)
  (if (not (find-package "LIFT_COMM"))
    (make-package "LIFT_COMM"))
  (shadow 'LiftLeft (find-package "LIFT_COMM")))
(unless (find-package "LIFT_COMM::LIFTLEFT")
  (make-package "LIFT_COMM::LIFTLEFT"))
(unless (find-package "LIFT_COMM::LIFTLEFTREQUEST")
  (make-package "LIFT_COMM::LIFTLEFTREQUEST"))
(unless (find-package "LIFT_COMM::LIFTLEFTRESPONSE")
  (make-package "LIFT_COMM::LIFTLEFTRESPONSE"))

(in-package "ROS")





(defclass lift_comm::LiftLeftRequest
  :super ros::object
  :slots (_left ))

(defmethod lift_comm::LiftLeftRequest
  (:init
   (&key
    ((:left __left) nil)
    )
   (send-super :init)
   (setq _left __left)
   self)
  (:left
   (&optional (__left :null))
   (if (not (eq __left :null)) (setq _left __left)) _left)
  (:serialization-length
   ()
   (+
    ;; bool _left
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _left
       (if _left (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _left
     (setq _left (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass lift_comm::LiftLeftResponse
  :super ros::object
  :slots (_roger ))

(defmethod lift_comm::LiftLeftResponse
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

(defclass lift_comm::LiftLeft
  :super ros::object
  :slots ())

(setf (get lift_comm::LiftLeft :md5sum-) "522c0927ced0e3e160206e6c44b85424")
(setf (get lift_comm::LiftLeft :datatype-) "lift_comm/LiftLeft")
(setf (get lift_comm::LiftLeft :request) lift_comm::LiftLeftRequest)
(setf (get lift_comm::LiftLeft :response) lift_comm::LiftLeftResponse)

(defmethod lift_comm::LiftLeftRequest
  (:response () (instance lift_comm::LiftLeftResponse :init)))

(setf (get lift_comm::LiftLeftRequest :md5sum-) "522c0927ced0e3e160206e6c44b85424")
(setf (get lift_comm::LiftLeftRequest :datatype-) "lift_comm/LiftLeftRequest")
(setf (get lift_comm::LiftLeftRequest :definition-)
      "# Request
bool left
---
# Response
bool roger
")

(setf (get lift_comm::LiftLeftResponse :md5sum-) "522c0927ced0e3e160206e6c44b85424")
(setf (get lift_comm::LiftLeftResponse :datatype-) "lift_comm/LiftLeftResponse")
(setf (get lift_comm::LiftLeftResponse :definition-)
      "# Request
bool left
---
# Response
bool roger
")



(provide :lift_comm/LiftLeft "522c0927ced0e3e160206e6c44b85424")


