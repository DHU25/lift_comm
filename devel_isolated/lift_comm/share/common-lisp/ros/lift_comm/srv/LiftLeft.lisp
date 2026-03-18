; Auto-generated. Do not edit!


(cl:in-package lift_comm-srv)


;//! \htmlinclude LiftLeft-request.msg.html

(cl:defclass <LiftLeft-request> (roslisp-msg-protocol:ros-message)
  ((left
    :reader left
    :initarg :left
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass LiftLeft-request (<LiftLeft-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LiftLeft-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LiftLeft-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name lift_comm-srv:<LiftLeft-request> is deprecated: use lift_comm-srv:LiftLeft-request instead.")))

(cl:ensure-generic-function 'left-val :lambda-list '(m))
(cl:defmethod left-val ((m <LiftLeft-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader lift_comm-srv:left-val is deprecated.  Use lift_comm-srv:left instead.")
  (left m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LiftLeft-request>) ostream)
  "Serializes a message object of type '<LiftLeft-request>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'left) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LiftLeft-request>) istream)
  "Deserializes a message object of type '<LiftLeft-request>"
    (cl:setf (cl:slot-value msg 'left) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LiftLeft-request>)))
  "Returns string type for a service object of type '<LiftLeft-request>"
  "lift_comm/LiftLeftRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LiftLeft-request)))
  "Returns string type for a service object of type 'LiftLeft-request"
  "lift_comm/LiftLeftRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LiftLeft-request>)))
  "Returns md5sum for a message object of type '<LiftLeft-request>"
  "522c0927ced0e3e160206e6c44b85424")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LiftLeft-request)))
  "Returns md5sum for a message object of type 'LiftLeft-request"
  "522c0927ced0e3e160206e6c44b85424")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LiftLeft-request>)))
  "Returns full string definition for message of type '<LiftLeft-request>"
  (cl:format cl:nil "# Request~%bool left~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LiftLeft-request)))
  "Returns full string definition for message of type 'LiftLeft-request"
  (cl:format cl:nil "# Request~%bool left~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LiftLeft-request>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LiftLeft-request>))
  "Converts a ROS message object to a list"
  (cl:list 'LiftLeft-request
    (cl:cons ':left (left msg))
))
;//! \htmlinclude LiftLeft-response.msg.html

(cl:defclass <LiftLeft-response> (roslisp-msg-protocol:ros-message)
  ((roger
    :reader roger
    :initarg :roger
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass LiftLeft-response (<LiftLeft-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LiftLeft-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LiftLeft-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name lift_comm-srv:<LiftLeft-response> is deprecated: use lift_comm-srv:LiftLeft-response instead.")))

(cl:ensure-generic-function 'roger-val :lambda-list '(m))
(cl:defmethod roger-val ((m <LiftLeft-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader lift_comm-srv:roger-val is deprecated.  Use lift_comm-srv:roger instead.")
  (roger m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LiftLeft-response>) ostream)
  "Serializes a message object of type '<LiftLeft-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'roger) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LiftLeft-response>) istream)
  "Deserializes a message object of type '<LiftLeft-response>"
    (cl:setf (cl:slot-value msg 'roger) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LiftLeft-response>)))
  "Returns string type for a service object of type '<LiftLeft-response>"
  "lift_comm/LiftLeftResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LiftLeft-response)))
  "Returns string type for a service object of type 'LiftLeft-response"
  "lift_comm/LiftLeftResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LiftLeft-response>)))
  "Returns md5sum for a message object of type '<LiftLeft-response>"
  "522c0927ced0e3e160206e6c44b85424")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LiftLeft-response)))
  "Returns md5sum for a message object of type 'LiftLeft-response"
  "522c0927ced0e3e160206e6c44b85424")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LiftLeft-response>)))
  "Returns full string definition for message of type '<LiftLeft-response>"
  (cl:format cl:nil "# Response~%bool roger~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LiftLeft-response)))
  "Returns full string definition for message of type 'LiftLeft-response"
  (cl:format cl:nil "# Response~%bool roger~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LiftLeft-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LiftLeft-response>))
  "Converts a ROS message object to a list"
  (cl:list 'LiftLeft-response
    (cl:cons ':roger (roger msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'LiftLeft)))
  'LiftLeft-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'LiftLeft)))
  'LiftLeft-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LiftLeft)))
  "Returns string type for a service object of type '<LiftLeft>"
  "lift_comm/LiftLeft")