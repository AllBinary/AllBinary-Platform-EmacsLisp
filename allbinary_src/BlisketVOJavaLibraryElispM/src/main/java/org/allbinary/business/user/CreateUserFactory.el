;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.business.user

(defclass CreateUserFactory (JObject)
  ())

    
(defun CreateUserFactory.jnew_0 ()
  (let ((this (make-instance 'CreateUserFactory)))
    (CreateUserFactory.jinit_0 this)
    this))

(defun CreateUserFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun CreateUserFactory.jm_getInstance_1 (l_hashMap)
  (let (l_roleString l_role)
    (cl-block jreturn
        (if (not (null l_hashMap))
            (progn
            (setf l_roleString (jm_get_1 l_hashMap (JR.toString (UserRoleData.jstatic_NAME))))
            (if (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_roleString))
                (progn
                (setf l_role (UserRoleB.jm_getRole_1 l_roleString))
                (cl-return-from jreturn (jm_getInstance_1 (jm_getUserFactory_0 l_role) l_hashMap)))
                (progn
                (JR.throw (JR.newException "Exception" "No Role Specified")))))
            (progn
            (JR.throw (JR.newException "Exception" "Null HashMap")))))))


(JR.classPackage "CreateUserFactory" "org.allbinary.business.user")

