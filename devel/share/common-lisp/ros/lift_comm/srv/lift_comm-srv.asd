
(cl:in-package :asdf)

(defsystem "lift_comm-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "LiftCall" :depends-on ("_package_LiftCall"))
    (:file "_package_LiftCall" :depends-on ("_package"))
    (:file "LiftEnterPermission" :depends-on ("_package_LiftEnterPermission"))
    (:file "_package_LiftEnterPermission" :depends-on ("_package"))
    (:file "LiftEntered" :depends-on ("_package_LiftEntered"))
    (:file "_package_LiftEntered" :depends-on ("_package"))
    (:file "LiftExitPermission" :depends-on ("_package_LiftExitPermission"))
    (:file "_package_LiftExitPermission" :depends-on ("_package"))
    (:file "LiftLeft" :depends-on ("_package_LiftLeft"))
    (:file "_package_LiftLeft" :depends-on ("_package"))
  ))