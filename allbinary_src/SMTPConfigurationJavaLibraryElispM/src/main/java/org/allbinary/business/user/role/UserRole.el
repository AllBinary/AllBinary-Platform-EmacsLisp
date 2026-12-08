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
;;;; package org.allbinary.business.user.role

(defclass UserRole (JObject)
  ((f_basicUserRole :initform nil)
   (f_userFactoryInterface :initform nil)))

(JR.registerInterfaces (quote UserRole) (quote (Serializable )))

    
(defun UserRole.jnew_2 (l_aBasicUserRole l_aUserFactoryInterface)
  (let ((this (make-instance 'UserRole)))
    (UserRole.jinit_2 this l_aBasicUserRole l_aUserFactoryInterface)
    this))

(defun UserRole.jinit_2 (this l_aBasicUserRole l_aUserFactoryInterface)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicUserRole) l_aBasicUserRole)
        (setf (JR.lexicalField this 'f_userFactoryInterface) l_aUserFactoryInterface)))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this UserRole))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (JR.lexicalField this 'f_basicUserRole))))))

    
(unless (fboundp 'jm_getBasicUserRole_0) (cl-defgeneric jm_getBasicUserRole_0 (this)))
(cl-defmethod jm_getBasicUserRole_0 ((this UserRole))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basicUserRole)))))

    
(unless (fboundp 'jm_getUserFactory_0) (cl-defgeneric jm_getUserFactory_0 (this)))
(cl-defmethod jm_getUserFactory_0 ((this UserRole))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userFactoryInterface)))))

    
(unless (fboundp 'jm_getSessionTimeout_0) (cl-defgeneric jm_getSessionTimeout_0 (this)))
(cl-defmethod jm_getSessionTimeout_0 ((this UserRole))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSessionTimeout_0 (JR.lexicalField this 'f_basicUserRole))))))

    
(unless (fboundp 'jm_getSessionInactivityTimeout_0) (cl-defgeneric jm_getSessionInactivityTimeout_0 (this)))
(cl-defmethod jm_getSessionInactivityTimeout_0 ((this UserRole))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSessionInactivityTimeout_0 (JR.lexicalField this 'f_basicUserRole))))))
(JR.inheritStatics "UserRole" "Serializable")


(JR.classPackage "UserRole" "org.allbinary.business.user.role")

