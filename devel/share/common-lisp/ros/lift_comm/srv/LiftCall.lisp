; Auto-generated. Do not edit!


(cl:in-package lift_comm-srv)


;//! \htmlinclude LiftCall-request.msg.html

(cl:defclass <LiftCall-request> (roslisp-msg-protocol:ros-message)
  ((target_floor
    :reader target_floor
    :initarg :target_floor
    :type cl:fixnum
    :initform 0))
)

(cl:defclass LiftCall-request (<LiftCall-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LiftCall-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LiftCall-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name lift_comm-srv:<LiftCall-request> is deprecated: use lift_comm-srv:LiftCall-request instead.")))

(cl:ensure-generic-function 'target_floor-val :lambda-list '(m))
(cl:defmethod target_floor-val ((m <LiftCall-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader lift_comm-srv:target_floor-val is deprecated.  Use lift_comm-srv:target_floor instead.")
  (target_floor m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LiftCall-request>) ostream)
  "Serializes a message object of type '<LiftCall-request>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'target_floor)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LiftCall-request>) istream)
  "Deserializes a message object of type '<LiftCall-request>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'target_floor)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LiftCall-request>)))
  "Returns string type for a service object of type '<LiftCall-request>"
  "lift_comm/LiftCallRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LiftCall-request)))
  "Returns string type for a service object of type 'LiftCall-request"
  "lift_comm/LiftCallRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LiftCall-request>)))
  "Returns md5sum for a message object of type '<LiftCall-request>"
  "30bf6a8ca886ec45ac61a2f15d6032bf")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LiftCall-request)))
  "Returns md5sum for a message object of type 'LiftCall-request"
  "30bf6a8ca886ec45ac61a2f15d6032bf")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LiftCall-request>)))
  "Returns full string definition for message of type '<LiftCall-request>"
  (cl:format cl:nil "# Request~%uint8 target_floor~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LiftCall-request)))
  "Returns full string definition for message of type 'LiftCall-request"
  (cl:format cl:nil "# Request~%uint8 target_floor~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LiftCall-request>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LiftCall-request>))
  "Converts a ROS message object to a list"
  (cl:list 'LiftCall-request
    (cl:cons ':target_floor (target_floor msg))
))
;//! \htmlinclude LiftCall-response.msg.html

(cl:defclass <LiftCall-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass LiftCall-response (<LiftCall-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LiftCall-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LiftCall-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name lift_comm-srv:<LiftCall-response> is deprecated: use lift_comm-srv:LiftCall-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <LiftCall-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader lift_comm-srv:success-val is deprecated.  Use lift_comm-srv:success instead.")
  (success m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LiftCall-response>) ostream)
  "Serializes a message object of type '<LiftCall-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LiftCall-response>) istream)
  "Deserializes a message object of type '<LiftCall-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LiftCall-response>)))
  "Returns string type for a service object of type '<LiftCall-response>"
  "lift_comm/LiftCallResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LiftCall-response)))
  "Returns string type for a service object of type 'LiftCall-response"
  "lift_comm/LiftCallResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LiftCall-response>)))
  "Returns md5sum for a message object of type '<LiftCall-response>"
  "30bf6a8ca886ec45ac61a2f15d6032bf")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LiftCall-response)))
  "Returns md5sum for a message object of type 'LiftCall-response"
  "30bf6a8ca886ec45ac61a2f15d6032bf")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LiftCall-response>)))
  "Returns full string definition for message of type '<LiftCall-response>"
  (cl:format cl:nil "# Response~%bool success~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LiftCall-response)))
  "Returns full string definition for message of type 'LiftCall-response"
  (cl:format cl:nil "# Response~%bool success~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LiftCall-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LiftCall-response>))
  "Converts a ROS message object to a list"
  (cl:list 'LiftCall-response
    (cl:cons ':success (success msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'LiftCall)))
  'LiftCall-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'LiftCall)))
  'LiftCall-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LiftCall)))
  "Returns string type for a service object of type '<LiftCall>"
  "lift_comm/LiftCall")