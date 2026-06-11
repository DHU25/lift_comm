; Auto-generated. Do not edit!


(cl:in-package lift_comm-srv)


;//! \htmlinclude StateInquiry-request.msg.html

(cl:defclass <StateInquiry-request> (roslisp-msg-protocol:ros-message)
  ((state_inquiry
    :reader state_inquiry
    :initarg :state_inquiry
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass StateInquiry-request (<StateInquiry-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <StateInquiry-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'StateInquiry-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name lift_comm-srv:<StateInquiry-request> is deprecated: use lift_comm-srv:StateInquiry-request instead.")))

(cl:ensure-generic-function 'state_inquiry-val :lambda-list '(m))
(cl:defmethod state_inquiry-val ((m <StateInquiry-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader lift_comm-srv:state_inquiry-val is deprecated.  Use lift_comm-srv:state_inquiry instead.")
  (state_inquiry m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <StateInquiry-request>) ostream)
  "Serializes a message object of type '<StateInquiry-request>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'state_inquiry) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <StateInquiry-request>) istream)
  "Deserializes a message object of type '<StateInquiry-request>"
    (cl:setf (cl:slot-value msg 'state_inquiry) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<StateInquiry-request>)))
  "Returns string type for a service object of type '<StateInquiry-request>"
  "lift_comm/StateInquiryRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'StateInquiry-request)))
  "Returns string type for a service object of type 'StateInquiry-request"
  "lift_comm/StateInquiryRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<StateInquiry-request>)))
  "Returns md5sum for a message object of type '<StateInquiry-request>"
  "36d26c1d11a2d676c20f7077becd357d")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'StateInquiry-request)))
  "Returns md5sum for a message object of type 'StateInquiry-request"
  "36d26c1d11a2d676c20f7077becd357d")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<StateInquiry-request>)))
  "Returns full string definition for message of type '<StateInquiry-request>"
  (cl:format cl:nil "# Request~%bool state_inquiry~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'StateInquiry-request)))
  "Returns full string definition for message of type 'StateInquiry-request"
  (cl:format cl:nil "# Request~%bool state_inquiry~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <StateInquiry-request>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <StateInquiry-request>))
  "Converts a ROS message object to a list"
  (cl:list 'StateInquiry-request
    (cl:cons ':state_inquiry (state_inquiry msg))
))
;//! \htmlinclude StateInquiry-response.msg.html

(cl:defclass <StateInquiry-response> (roslisp-msg-protocol:ros-message)
  ((door_open
    :reader door_open
    :initarg :door_open
    :type cl:boolean
    :initform cl:nil)
   (current_floor
    :reader current_floor
    :initarg :current_floor
    :type cl:fixnum
    :initform 0)
   (up_down_state
    :reader up_down_state
    :initarg :up_down_state
    :type cl:fixnum
    :initform 0))
)

(cl:defclass StateInquiry-response (<StateInquiry-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <StateInquiry-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'StateInquiry-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name lift_comm-srv:<StateInquiry-response> is deprecated: use lift_comm-srv:StateInquiry-response instead.")))

(cl:ensure-generic-function 'door_open-val :lambda-list '(m))
(cl:defmethod door_open-val ((m <StateInquiry-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader lift_comm-srv:door_open-val is deprecated.  Use lift_comm-srv:door_open instead.")
  (door_open m))

(cl:ensure-generic-function 'current_floor-val :lambda-list '(m))
(cl:defmethod current_floor-val ((m <StateInquiry-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader lift_comm-srv:current_floor-val is deprecated.  Use lift_comm-srv:current_floor instead.")
  (current_floor m))

(cl:ensure-generic-function 'up_down_state-val :lambda-list '(m))
(cl:defmethod up_down_state-val ((m <StateInquiry-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader lift_comm-srv:up_down_state-val is deprecated.  Use lift_comm-srv:up_down_state instead.")
  (up_down_state m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <StateInquiry-response>) ostream)
  "Serializes a message object of type '<StateInquiry-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'door_open) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'current_floor)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'up_down_state)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <StateInquiry-response>) istream)
  "Deserializes a message object of type '<StateInquiry-response>"
    (cl:setf (cl:slot-value msg 'door_open) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'current_floor)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'up_down_state)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<StateInquiry-response>)))
  "Returns string type for a service object of type '<StateInquiry-response>"
  "lift_comm/StateInquiryResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'StateInquiry-response)))
  "Returns string type for a service object of type 'StateInquiry-response"
  "lift_comm/StateInquiryResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<StateInquiry-response>)))
  "Returns md5sum for a message object of type '<StateInquiry-response>"
  "36d26c1d11a2d676c20f7077becd357d")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'StateInquiry-response)))
  "Returns md5sum for a message object of type 'StateInquiry-response"
  "36d26c1d11a2d676c20f7077becd357d")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<StateInquiry-response>)))
  "Returns full string definition for message of type '<StateInquiry-response>"
  (cl:format cl:nil "# Response~%bool door_open~%uint8 current_floor~%uint8 up_down_state~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'StateInquiry-response)))
  "Returns full string definition for message of type 'StateInquiry-response"
  (cl:format cl:nil "# Response~%bool door_open~%uint8 current_floor~%uint8 up_down_state~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <StateInquiry-response>))
  (cl:+ 0
     1
     1
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <StateInquiry-response>))
  "Converts a ROS message object to a list"
  (cl:list 'StateInquiry-response
    (cl:cons ':door_open (door_open msg))
    (cl:cons ':current_floor (current_floor msg))
    (cl:cons ':up_down_state (up_down_state msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'StateInquiry)))
  'StateInquiry-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'StateInquiry)))
  'StateInquiry-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'StateInquiry)))
  "Returns string type for a service object of type '<StateInquiry>"
  "lift_comm/StateInquiry")