
(cl:in-package :asdf)

(defsystem "lift_comm-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "Hodor" :depends-on ("_package_Hodor"))
    (:file "_package_Hodor" :depends-on ("_package"))
    (:file "LiftCall" :depends-on ("_package_LiftCall"))
    (:file "_package_LiftCall" :depends-on ("_package"))
    (:file "StateInquiry" :depends-on ("_package_StateInquiry"))
    (:file "_package_StateInquiry" :depends-on ("_package"))
  ))