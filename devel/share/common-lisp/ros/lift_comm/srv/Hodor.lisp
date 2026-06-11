; Auto-generated. Do not edit!


(cl:in-package lift_comm-srv)


;//! \htmlinclude Hodor-request.msg.html

(cl:defclass <Hodor-request> (roslisp-msg-protocol:ros-message)
  ((hodor
    :reader hodor
    :initarg :hodor
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass Hodor-request (<Hodor-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Hodor-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Hodor-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name lift_comm-srv:<Hodor-request> is deprecated: use lift_comm-srv:Hodor-request instead.")))

(cl:ensure-generic-function 'hodor-val :lambda-list '(m))
(cl:defmethod hodor-val ((m <Hodor-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader lift_comm-srv:hodor-val is deprecated.  Use lift_comm-srv:hodor instead.")
  (hodor m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Hodor-request>) ostream)
  "Serializes a message object of type '<Hodor-request>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'hodor) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Hodor-request>) istream)
  "Deserializes a message object of type '<Hodor-request>"
    (cl:setf (cl:slot-value msg 'hodor) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Hodor-request>)))
  "Returns string type for a service object of type '<Hodor-request>"
  "lift_comm/HodorRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Hodor-request)))
  "Returns string type for a service object of type 'Hodor-request"
  "lift_comm/HodorRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Hodor-request>)))
  "Returns md5sum for a message object of type '<Hodor-request>"
  "7be7d20cae5fe76eb0bf286ccc4976c3")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Hodor-request)))
  "Returns md5sum for a message object of type 'Hodor-request"
  "7be7d20cae5fe76eb0bf286ccc4976c3")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Hodor-request>)))
  "Returns full string definition for message of type '<Hodor-request>"
  (cl:format cl:nil "# Request~%bool hodor~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Hodor-request)))
  "Returns full string definition for message of type 'Hodor-request"
  (cl:format cl:nil "# Request~%bool hodor~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Hodor-request>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Hodor-request>))
  "Converts a ROS message object to a list"
  (cl:list 'Hodor-request
    (cl:cons ':hodor (hodor msg))
))
;//! \htmlinclude Hodor-response.msg.html

(cl:defclass <Hodor-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass Hodor-response (<Hodor-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Hodor-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Hodor-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name lift_comm-srv:<Hodor-response> is deprecated: use lift_comm-srv:Hodor-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <Hodor-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader lift_comm-srv:success-val is deprecated.  Use lift_comm-srv:success instead.")
  (success m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Hodor-response>) ostream)
  "Serializes a message object of type '<Hodor-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Hodor-response>) istream)
  "Deserializes a message object of type '<Hodor-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Hodor-response>)))
  "Returns string type for a service object of type '<Hodor-response>"
  "lift_comm/HodorResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Hodor-response)))
  "Returns string type for a service object of type 'Hodor-response"
  "lift_comm/HodorResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Hodor-response>)))
  "Returns md5sum for a message object of type '<Hodor-response>"
  "7be7d20cae5fe76eb0bf286ccc4976c3")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Hodor-response)))
  "Returns md5sum for a message object of type 'Hodor-response"
  "7be7d20cae5fe76eb0bf286ccc4976c3")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Hodor-response>)))
  "Returns full string definition for message of type '<Hodor-response>"
  (cl:format cl:nil "# Response~%bool success~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Hodor-response)))
  "Returns full string definition for message of type 'Hodor-response"
  (cl:format cl:nil "# Response~%bool success~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Hodor-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Hodor-response>))
  "Converts a ROS message object to a list"
  (cl:list 'Hodor-response
    (cl:cons ':success (success msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'Hodor)))
  'Hodor-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'Hodor)))
  'Hodor-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Hodor)))
  "Returns string type for a service object of type '<Hodor>"
  "lift_comm/Hodor")