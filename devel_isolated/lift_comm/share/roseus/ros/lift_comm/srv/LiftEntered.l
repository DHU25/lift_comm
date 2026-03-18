;; Auto-generated. Do not edit!


(when (boundp 'lift_comm::LiftEntered)
  (if (not (find-package "LIFT_COMM"))
    (make-package "LIFT_COMM"))
  (shadow 'LiftEntered (find-package "LIFT_COMM")))
(unless (find-package "LIFT_COMM::LIFTENTERED")
  (make-package "LIFT_COMM::LIFTENTERED"))
(unless (find-package "LIFT_COMM::LIFTENTEREDREQUEST")
  (make-package "LIFT_COMM::LIFTENTEREDREQUEST"))
(unless (find-package "LIFT_COMM::LIFTENTEREDRESPONSE")
  (make-package "LIFT_COMM::LIFTENTEREDRESPONSE"))

(in-package "ROS")





(defclass lift_comm::LiftEnteredRequest
  :super ros::object
  :slots (_entered ))

(defmethod lift_comm::LiftEnteredRequest
  (:init
   (&key
    ((:entered __entered) nil)
    )
   (send-super :init)
   (setq _entered __entered)
   self)
  (:entered
   (&optional (__entered :null))
   (if (not (eq __entered :null)) (setq _entered __entered)) _entered)
  (:serialization-length
   ()
   (+
    ;; bool _entered
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _entered
       (if _entered (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _entered
     (setq _entered (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass lift_comm::LiftEnteredResponse
  :super ros::object
  :slots (_roger ))

(defmethod lift_comm::LiftEnteredResponse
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

(defclass lift_comm::LiftEntered
  :super ros::object
  :slots ())

(setf (get lift_comm::LiftEntered :md5sum-) "a195966ece24d1f0aa5b122c0a0defb2")
(setf (get lift_comm::LiftEntered :datatype-) "lift_comm/LiftEntered")
(setf (get lift_comm::LiftEntered :request) lift_comm::LiftEnteredRequest)
(setf (get lift_comm::LiftEntered :response) lift_comm::LiftEnteredResponse)

(defmethod lift_comm::LiftEnteredRequest
  (:response () (instance lift_comm::LiftEnteredResponse :init)))

(setf (get lift_comm::LiftEnteredRequest :md5sum-) "a195966ece24d1f0aa5b122c0a0defb2")
(setf (get lift_comm::LiftEnteredRequest :datatype-) "lift_comm/LiftEnteredRequest")
(setf (get lift_comm::LiftEnteredRequest :definition-)
      "# Request
bool entered
---
# Response
bool roger
")

(setf (get lift_comm::LiftEnteredResponse :md5sum-) "a195966ece24d1f0aa5b122c0a0defb2")
(setf (get lift_comm::LiftEnteredResponse :datatype-) "lift_comm/LiftEnteredResponse")
(setf (get lift_comm::LiftEnteredResponse :definition-)
      "# Request
bool entered
---
# Response
bool roger
")



(provide :lift_comm/LiftEntered "a195966ece24d1f0aa5b122c0a0defb2")


