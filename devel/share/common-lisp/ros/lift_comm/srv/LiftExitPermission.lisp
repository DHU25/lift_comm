; Auto-generated. Do not edit!


(cl:in-package lift_comm-srv)


;//! \htmlinclude LiftExitPermission-request.msg.html

(cl:defclass <LiftExitPermission-request> (roslisp-msg-protocol:ros-message)
  ((can_exit
    :reader can_exit
    :initarg :can_exit
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass LiftExitPermission-request (<LiftExitPermission-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LiftExitPermission-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LiftExitPermission-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name lift_comm-srv:<LiftExitPermission-request> is deprecated: use lift_comm-srv:LiftExitPermission-request instead.")))

(cl:ensure-generic-function 'can_exit-val :lambda-list '(m))
(cl:defmethod can_exit-val ((m <LiftExitPermission-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader lift_comm-srv:can_exit-val is deprecated.  Use lift_comm-srv:can_exit instead.")
  (can_exit m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LiftExitPermission-request>) ostream)
  "Serializes a message object of type '<LiftExitPermission-request>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'can_exit) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LiftExitPermission-request>) istream)
  "Deserializes a message object of type '<LiftExitPermission-request>"
    (cl:setf (cl:slot-value msg 'can_exit) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LiftExitPermission-request>)))
  "Returns string type for a service object of type '<LiftExitPermission-request>"
  "lift_comm/LiftExitPermissionRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LiftExitPermission-request)))
  "Returns string type for a service object of type 'LiftExitPermission-request"
  "lift_comm/LiftExitPermissionRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LiftExitPermission-request>)))
  "Returns md5sum for a message object of type '<LiftExitPermission-request>"
  "56368a6b9e6fde17fe6e080ac481ad02")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LiftExitPermission-request)))
  "Returns md5sum for a message object of type 'LiftExitPermission-request"
  "56368a6b9e6fde17fe6e080ac481ad02")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LiftExitPermission-request>)))
  "Returns full string definition for message of type '<LiftExitPermission-request>"
  (cl:format cl:nil "# Request~%bool can_exit~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LiftExitPermission-request)))
  "Returns full string definition for message of type 'LiftExitPermission-request"
  (cl:format cl:nil "# Request~%bool can_exit~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LiftExitPermission-request>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LiftExitPermission-request>))
  "Converts a ROS message object to a list"
  (cl:list 'LiftExitPermission-request
    (cl:cons ':can_exit (can_exit msg))
))
;//! \htmlinclude LiftExitPermission-response.msg.html

(cl:defclass <LiftExitPermission-response> (roslisp-msg-protocol:ros-message)
  ((roger
    :reader roger
    :initarg :roger
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass LiftExitPermission-response (<LiftExitPermission-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LiftExitPermission-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LiftExitPermission-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name lift_comm-srv:<LiftExitPermission-response> is deprecated: use lift_comm-srv:LiftExitPermission-response instead.")))

(cl:ensure-generic-function 'roger-val :lambda-list '(m))
(cl:defmethod roger-val ((m <LiftExitPermission-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader lift_comm-srv:roger-val is deprecated.  Use lift_comm-srv:roger instead.")
  (roger m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LiftExitPermission-response>) ostream)
  "Serializes a message object of type '<LiftExitPermission-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'roger) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LiftExitPermission-response>) istream)
  "Deserializes a message object of type '<LiftExitPermission-response>"
    (cl:setf (cl:slot-value msg 'roger) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LiftExitPermission-response>)))
  "Returns string type for a service object of type '<LiftExitPermission-response>"
  "lift_comm/LiftExitPermissionResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LiftExitPermission-response)))
  "Returns string type for a service object of type 'LiftExitPermission-response"
  "lift_comm/LiftExitPermissionResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LiftExitPermission-response>)))
  "Returns md5sum for a message object of type '<LiftExitPermission-response>"
  "56368a6b9e6fde17fe6e080ac481ad02")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LiftExitPermission-response)))
  "Returns md5sum for a message object of type 'LiftExitPermission-response"
  "56368a6b9e6fde17fe6e080ac481ad02")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LiftExitPermission-response>)))
  "Returns full string definition for message of type '<LiftExitPermission-response>"
  (cl:format cl:nil "# Response~%bool roger~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LiftExitPermission-response)))
  "Returns full string definition for message of type 'LiftExitPermission-response"
  (cl:format cl:nil "# Response~%bool roger~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LiftExitPermission-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LiftExitPermission-response>))
  "Converts a ROS message object to a list"
  (cl:list 'LiftExitPermission-response
    (cl:cons ':roger (roger msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'LiftExitPermission)))
  'LiftExitPermission-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'LiftExitPermission)))
  'LiftExitPermission-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LiftExitPermission)))
  "Returns string type for a service object of type '<LiftExitPermission>"
  "lift_comm/LiftExitPermission")