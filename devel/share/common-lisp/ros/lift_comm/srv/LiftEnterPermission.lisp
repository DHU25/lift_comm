; Auto-generated. Do not edit!


(cl:in-package lift_comm-srv)


;//! \htmlinclude LiftEnterPermission-request.msg.html

(cl:defclass <LiftEnterPermission-request> (roslisp-msg-protocol:ros-message)
  ((can_enter
    :reader can_enter
    :initarg :can_enter
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass LiftEnterPermission-request (<LiftEnterPermission-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LiftEnterPermission-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LiftEnterPermission-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name lift_comm-srv:<LiftEnterPermission-request> is deprecated: use lift_comm-srv:LiftEnterPermission-request instead.")))

(cl:ensure-generic-function 'can_enter-val :lambda-list '(m))
(cl:defmethod can_enter-val ((m <LiftEnterPermission-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader lift_comm-srv:can_enter-val is deprecated.  Use lift_comm-srv:can_enter instead.")
  (can_enter m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LiftEnterPermission-request>) ostream)
  "Serializes a message object of type '<LiftEnterPermission-request>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'can_enter) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LiftEnterPermission-request>) istream)
  "Deserializes a message object of type '<LiftEnterPermission-request>"
    (cl:setf (cl:slot-value msg 'can_enter) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LiftEnterPermission-request>)))
  "Returns string type for a service object of type '<LiftEnterPermission-request>"
  "lift_comm/LiftEnterPermissionRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LiftEnterPermission-request)))
  "Returns string type for a service object of type 'LiftEnterPermission-request"
  "lift_comm/LiftEnterPermissionRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LiftEnterPermission-request>)))
  "Returns md5sum for a message object of type '<LiftEnterPermission-request>"
  "c59adb84441357144b3ced8b35753345")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LiftEnterPermission-request)))
  "Returns md5sum for a message object of type 'LiftEnterPermission-request"
  "c59adb84441357144b3ced8b35753345")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LiftEnterPermission-request>)))
  "Returns full string definition for message of type '<LiftEnterPermission-request>"
  (cl:format cl:nil "# Request~%bool can_enter~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LiftEnterPermission-request)))
  "Returns full string definition for message of type 'LiftEnterPermission-request"
  (cl:format cl:nil "# Request~%bool can_enter~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LiftEnterPermission-request>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LiftEnterPermission-request>))
  "Converts a ROS message object to a list"
  (cl:list 'LiftEnterPermission-request
    (cl:cons ':can_enter (can_enter msg))
))
;//! \htmlinclude LiftEnterPermission-response.msg.html

(cl:defclass <LiftEnterPermission-response> (roslisp-msg-protocol:ros-message)
  ((roger
    :reader roger
    :initarg :roger
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass LiftEnterPermission-response (<LiftEnterPermission-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LiftEnterPermission-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LiftEnterPermission-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name lift_comm-srv:<LiftEnterPermission-response> is deprecated: use lift_comm-srv:LiftEnterPermission-response instead.")))

(cl:ensure-generic-function 'roger-val :lambda-list '(m))
(cl:defmethod roger-val ((m <LiftEnterPermission-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader lift_comm-srv:roger-val is deprecated.  Use lift_comm-srv:roger instead.")
  (roger m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LiftEnterPermission-response>) ostream)
  "Serializes a message object of type '<LiftEnterPermission-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'roger) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LiftEnterPermission-response>) istream)
  "Deserializes a message object of type '<LiftEnterPermission-response>"
    (cl:setf (cl:slot-value msg 'roger) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LiftEnterPermission-response>)))
  "Returns string type for a service object of type '<LiftEnterPermission-response>"
  "lift_comm/LiftEnterPermissionResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LiftEnterPermission-response)))
  "Returns string type for a service object of type 'LiftEnterPermission-response"
  "lift_comm/LiftEnterPermissionResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LiftEnterPermission-response>)))
  "Returns md5sum for a message object of type '<LiftEnterPermission-response>"
  "c59adb84441357144b3ced8b35753345")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LiftEnterPermission-response)))
  "Returns md5sum for a message object of type 'LiftEnterPermission-response"
  "c59adb84441357144b3ced8b35753345")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LiftEnterPermission-response>)))
  "Returns full string definition for message of type '<LiftEnterPermission-response>"
  (cl:format cl:nil "# Response~%bool roger~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LiftEnterPermission-response)))
  "Returns full string definition for message of type 'LiftEnterPermission-response"
  (cl:format cl:nil "# Response~%bool roger~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LiftEnterPermission-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LiftEnterPermission-response>))
  "Converts a ROS message object to a list"
  (cl:list 'LiftEnterPermission-response
    (cl:cons ':roger (roger msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'LiftEnterPermission)))
  'LiftEnterPermission-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'LiftEnterPermission)))
  'LiftEnterPermission-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LiftEnterPermission)))
  "Returns string type for a service object of type '<LiftEnterPermission>"
  "lift_comm/LiftEnterPermission")