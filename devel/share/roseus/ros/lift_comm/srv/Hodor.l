;; Auto-generated. Do not edit!


(when (boundp 'lift_comm::Hodor)
  (if (not (find-package "LIFT_COMM"))
    (make-package "LIFT_COMM"))
  (shadow 'Hodor (find-package "LIFT_COMM")))
(unless (find-package "LIFT_COMM::HODOR")
  (make-package "LIFT_COMM::HODOR"))
(unless (find-package "LIFT_COMM::HODORREQUEST")
  (make-package "LIFT_COMM::HODORREQUEST"))
(unless (find-package "LIFT_COMM::HODORRESPONSE")
  (make-package "LIFT_COMM::HODORRESPONSE"))

(in-package "ROS")





(defclass lift_comm::HodorRequest
  :super ros::object
  :slots (_hodor ))

(defmethod lift_comm::HodorRequest
  (:init
   (&key
    ((:hodor __hodor) nil)
    )
   (send-super :init)
   (setq _hodor __hodor)
   self)
  (:hodor
   (&optional (__hodor :null))
   (if (not (eq __hodor :null)) (setq _hodor __hodor)) _hodor)
  (:serialization-length
   ()
   (+
    ;; bool _hodor
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _hodor
       (if _hodor (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _hodor
     (setq _hodor (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass lift_comm::HodorResponse
  :super ros::object
  :slots (_success ))

(defmethod lift_comm::HodorResponse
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

(defclass lift_comm::Hodor
  :super ros::object
  :slots ())

(setf (get lift_comm::Hodor :md5sum-) "7be7d20cae5fe76eb0bf286ccc4976c3")
(setf (get lift_comm::Hodor :datatype-) "lift_comm/Hodor")
(setf (get lift_comm::Hodor :request) lift_comm::HodorRequest)
(setf (get lift_comm::Hodor :response) lift_comm::HodorResponse)

(defmethod lift_comm::HodorRequest
  (:response () (instance lift_comm::HodorResponse :init)))

(setf (get lift_comm::HodorRequest :md5sum-) "7be7d20cae5fe76eb0bf286ccc4976c3")
(setf (get lift_comm::HodorRequest :datatype-) "lift_comm/HodorRequest")
(setf (get lift_comm::HodorRequest :definition-)
      "# Request
bool hodor
---
# Response
bool success

")

(setf (get lift_comm::HodorResponse :md5sum-) "7be7d20cae5fe76eb0bf286ccc4976c3")
(setf (get lift_comm::HodorResponse :datatype-) "lift_comm/HodorResponse")
(setf (get lift_comm::HodorResponse :definition-)
      "# Request
bool hodor
---
# Response
bool success

")



(provide :lift_comm/Hodor "7be7d20cae5fe76eb0bf286ccc4976c3")


