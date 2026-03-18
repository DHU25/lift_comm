; Auto-generated. Do not edit!


(cl:in-package lift_comm-srv)


;//! \htmlinclude LiftEntered-request.msg.html

(cl:defclass <LiftEntered-request> (roslisp-msg-protocol:ros-message)
  ((entered
    :reader entered
    :initarg :entered
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass LiftEntered-request (<LiftEntered-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LiftEntered-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LiftEntered-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name lift_comm-srv:<LiftEntered-request> is deprecated: use lift_comm-srv:LiftEntered-request instead.")))

(cl:ensure-generic-function 'entered-val :lambda-list '(m))
(cl:defmethod entered-val ((m <LiftEntered-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader lift_comm-srv:entered-val is deprecated.  Use lift_comm-srv:entered instead.")
  (entered m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LiftEntered-request>) ostream)
  "Serializes a message object of type '<LiftEntered-request>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'entered) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LiftEntered-request>) istream)
  "Deserializes a message object of type '<LiftEntered-request>"
    (cl:setf (cl:slot-value msg 'entered) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LiftEntered-request>)))
  "Returns string type for a service object of type '<LiftEntered-request>"
  "lift_comm/LiftEnteredRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LiftEntered-request)))
  "Returns string type for a service object of type 'LiftEntered-request"
  "lift_comm/LiftEnteredRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LiftEntered-request>)))
  "Returns md5sum for a message object of type '<LiftEntered-request>"
  "a195966ece24d1f0aa5b122c0a0defb2")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LiftEntered-request)))
  "Returns md5sum for a message object of type 'LiftEntered-request"
  "a195966ece24d1f0aa5b122c0a0defb2")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LiftEntered-request>)))
  "Returns full string definition for message of type '<LiftEntered-request>"
  (cl:format cl:nil "# Request~%bool entered~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LiftEntered-request)))
  "Returns full string definition for message of type 'LiftEntered-request"
  (cl:format cl:nil "# Request~%bool entered~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LiftEntered-request>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LiftEntered-request>))
  "Converts a ROS message object to a list"
  (cl:list 'LiftEntered-request
    (cl:cons ':entered (entered msg))
))
;//! \htmlinclude LiftEntered-response.msg.html

(cl:defclass <LiftEntered-response> (roslisp-msg-protocol:ros-message)
  ((roger
    :reader roger
    :initarg :roger
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass LiftEntered-response (<LiftEntered-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LiftEntered-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LiftEntered-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name lift_comm-srv:<LiftEntered-response> is deprecated: use lift_comm-srv:LiftEntered-response instead.")))

(cl:ensure-generic-function 'roger-val :lambda-list '(m))
(cl:defmethod roger-val ((m <LiftEntered-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader lift_comm-srv:roger-val is deprecated.  Use lift_comm-srv:roger instead.")
  (roger m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LiftEntered-response>) ostream)
  "Serializes a message object of type '<LiftEntered-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'roger) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LiftEntered-response>) istream)
  "Deserializes a message object of type '<LiftEntered-response>"
    (cl:setf (cl:slot-value msg 'roger) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LiftEntered-response>)))
  "Returns string type for a service object of type '<LiftEntered-response>"
  "lift_comm/LiftEnteredResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LiftEntered-response)))
  "Returns string type for a service object of type 'LiftEntered-response"
  "lift_comm/LiftEnteredResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LiftEntered-response>)))
  "Returns md5sum for a message object of type '<LiftEntered-response>"
  "a195966ece24d1f0aa5b122c0a0defb2")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LiftEntered-response)))
  "Returns md5sum for a message object of type 'LiftEntered-response"
  "a195966ece24d1f0aa5b122c0a0defb2")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LiftEntered-response>)))
  "Returns full string definition for message of type '<LiftEntered-response>"
  (cl:format cl:nil "# Response~%bool roger~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LiftEntered-response)))
  "Returns full string definition for message of type 'LiftEntered-response"
  (cl:format cl:nil "# Response~%bool roger~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LiftEntered-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LiftEntered-response>))
  "Converts a ROS message object to a list"
  (cl:list 'LiftEntered-response
    (cl:cons ':roger (roger msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'LiftEntered)))
  'LiftEntered-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'LiftEntered)))
  'LiftEntered-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LiftEntered)))
  "Returns string type for a service object of type '<LiftEntered>"
  "lift_comm/LiftEntered")