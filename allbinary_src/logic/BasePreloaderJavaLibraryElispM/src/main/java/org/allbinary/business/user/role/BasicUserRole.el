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

(defclass BasicUserRole (JObject)
  ((f_m_int_RoleId :initform 0)
   (f_role :initform nil)
   (f_displayValue :initform nil)
   (f_sessionTimeout :initform 0)
   (f_sessionInactivityTimeout :initform 0)))

(JR.registerInterfaces (quote BasicUserRole) (quote (Serializable )))

    
(defun BasicUserRole.jnew_4 (l_aRole l_a_int_RoleId l_aSessionTimeout l_aSessionInactivityTimeout)
  (let ((this (make-instance 'BasicUserRole)))
    (BasicUserRole.jinit_4 this l_aRole l_a_int_RoleId l_aSessionTimeout l_aSessionInactivityTimeout)
    this))

(defun BasicUserRole.jinit_4 (this l_aRole l_a_int_RoleId l_aSessionTimeout l_aSessionInactivityTimeout)
  (let ()
    (cl-block jreturn
        (BasicUserRole.jinit_5 this l_aRole l_aRole l_a_int_RoleId l_aSessionTimeout l_aSessionInactivityTimeout)))
  this)

    
(defun BasicUserRole.jnew_5 (l_aRole l_aDisplayValue l_a_int_RoleId l_aSessionTimeout l_aSessionInactivityTimeout)
  (let ((this (make-instance 'BasicUserRole)))
    (BasicUserRole.jinit_5 this l_aRole l_aDisplayValue l_a_int_RoleId l_aSessionTimeout l_aSessionInactivityTimeout)
    this))

(defun BasicUserRole.jinit_5 (this l_aRole l_aDisplayValue l_a_int_RoleId l_aSessionTimeout l_aSessionInactivityTimeout)
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_m_int_RoleId) l_a_int_RoleId)
        (setf (JR.lexicalField this 'f_role) l_aRole)
        (setf (JR.lexicalField this 'f_displayValue) l_aDisplayValue)
        (setf (JR.lexicalField this 'f_sessionTimeout) l_aSessionTimeout)
        (setf (JR.lexicalField this 'f_sessionInactivityTimeout) l_aSessionInactivityTimeout)
        (jm_add_1 (slot-value (BasicUserRoles.jm_getInstance_0) 'f_roleVector) this)))
  this)

    
(unless (fboundp 'jm_getRoleId_0) (cl-defgeneric jm_getRoleId_0 (this)))
(cl-defmethod jm_getRoleId_0 ((this BasicUserRole))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_m_int_RoleId)))))

    
(unless (fboundp 'jm_getRole_0) (cl-defgeneric jm_getRole_0 (this)))
(cl-defmethod jm_getRole_0 ((this BasicUserRole))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_role)))))

    
(unless (fboundp 'jm_getSessionTimeout_0) (cl-defgeneric jm_getSessionTimeout_0 (this)))
(cl-defmethod jm_getSessionTimeout_0 ((this BasicUserRole))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_sessionTimeout)))))

    
(unless (fboundp 'jm_getSessionInactivityTimeout_0) (cl-defgeneric jm_getSessionInactivityTimeout_0 (this)))
(cl-defmethod jm_getSessionInactivityTimeout_0 ((this BasicUserRole))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_sessionInactivityTimeout)))))

    
(unless (fboundp 'jm_equals_1) (cl-defgeneric jm_equals_1 (this p1)))
(cl-defmethod jm_equals_1 ((this BasicUserRole) l_basicUserRole)
  (let ()
    (cl-block jreturn
        (if (= (jm_getRoleId_0 this) (jm_getRoleId_0 l_basicUserRole))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BasicUserRole))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getRole_0 this)))))
(JR.inheritStatics "BasicUserRole" "Serializable")


(JR.classPackage "BasicUserRole" "org.allbinary.business.user.role")

