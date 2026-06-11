;; Auto-generated. Do not edit!


(when (boundp 'lift_comm::StateInquiry)
  (if (not (find-package "LIFT_COMM"))
    (make-package "LIFT_COMM"))
  (shadow 'StateInquiry (find-package "LIFT_COMM")))
(unless (find-package "LIFT_COMM::STATEINQUIRY")
  (make-package "LIFT_COMM::STATEINQUIRY"))
(unless (find-package "LIFT_COMM::STATEINQUIRYREQUEST")
  (make-package "LIFT_COMM::STATEINQUIRYREQUEST"))
(unless (find-package "LIFT_COMM::STATEINQUIRYRESPONSE")
  (make-package "LIFT_COMM::STATEINQUIRYRESPONSE"))

(in-package "ROS")





(defclass lift_comm::StateInquiryRequest
  :super ros::object
  :slots (_state_inquiry ))

(defmethod lift_comm::StateInquiryRequest
  (:init
   (&key
    ((:state_inquiry __state_inquiry) nil)
    )
   (send-super :init)
   (setq _state_inquiry __state_inquiry)
   self)
  (:state_inquiry
   (&optional (__state_inquiry :null))
   (if (not (eq __state_inquiry :null)) (setq _state_inquiry __state_inquiry)) _state_inquiry)
  (:serialization-length
   ()
   (+
    ;; bool _state_inquiry
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _state_inquiry
       (if _state_inquiry (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _state_inquiry
     (setq _state_inquiry (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass lift_comm::StateInquiryResponse
  :super ros::object
  :slots (_door_open _current_floor _up_down_state ))

(defmethod lift_comm::StateInquiryResponse
  (:init
   (&key
    ((:door_open __door_open) nil)
    ((:current_floor __current_floor) 0)
    ((:up_down_state __up_down_state) 0)
    )
   (send-super :init)
   (setq _door_open __door_open)
   (setq _current_floor (round __current_floor))
   (setq _up_down_state (round __up_down_state))
   self)
  (:door_open
   (&optional (__door_open :null))
   (if (not (eq __door_open :null)) (setq _door_open __door_open)) _door_open)
  (:current_floor
   (&optional __current_floor)
   (if __current_floor (setq _current_floor __current_floor)) _current_floor)
  (:up_down_state
   (&optional __up_down_state)
   (if __up_down_state (setq _up_down_state __up_down_state)) _up_down_state)
  (:serialization-length
   ()
   (+
    ;; bool _door_open
    1
    ;; uint8 _current_floor
    1
    ;; uint8 _up_down_state
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _door_open
       (if _door_open (write-byte -1 s) (write-byte 0 s))
     ;; uint8 _current_floor
       (write-byte _current_floor s)
     ;; uint8 _up_down_state
       (write-byte _up_down_state s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _door_open
     (setq _door_open (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; uint8 _current_floor
     (setq _current_floor (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _up_down_state
     (setq _up_down_state (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(defclass lift_comm::StateInquiry
  :super ros::object
  :slots ())

(setf (get lift_comm::StateInquiry :md5sum-) "36d26c1d11a2d676c20f7077becd357d")
(setf (get lift_comm::StateInquiry :datatype-) "lift_comm/StateInquiry")
(setf (get lift_comm::StateInquiry :request) lift_comm::StateInquiryRequest)
(setf (get lift_comm::StateInquiry :response) lift_comm::StateInquiryResponse)

(defmethod lift_comm::StateInquiryRequest
  (:response () (instance lift_comm::StateInquiryResponse :init)))

(setf (get lift_comm::StateInquiryRequest :md5sum-) "36d26c1d11a2d676c20f7077becd357d")
(setf (get lift_comm::StateInquiryRequest :datatype-) "lift_comm/StateInquiryRequest")
(setf (get lift_comm::StateInquiryRequest :definition-)
      "# Request
bool state_inquiry
---
# Response
bool door_open
uint8 current_floor
uint8 up_down_state

")

(setf (get lift_comm::StateInquiryResponse :md5sum-) "36d26c1d11a2d676c20f7077becd357d")
(setf (get lift_comm::StateInquiryResponse :datatype-) "lift_comm/StateInquiryResponse")
(setf (get lift_comm::StateInquiryResponse :definition-)
      "# Request
bool state_inquiry
---
# Response
bool door_open
uint8 current_floor
uint8 up_down_state

")



(provide :lift_comm/StateInquiry "36d26c1d11a2d676c20f7077becd357d")


