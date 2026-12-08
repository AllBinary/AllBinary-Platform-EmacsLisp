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

(defclass StoreRoleFactory (JObject)
  ((f_roles :initform nil)
   (f_subscriberRoles :initform nil)
   (f_wholesaleRoles :initform nil)))

(defvar StoreRoleFactory.jcell_instance :jnone)
(defun StoreRoleFactory.jstatic_instance ()
  (when (eq StoreRoleFactory.jcell_instance :jnone) (setq StoreRoleFactory.jcell_instance nil) (setq StoreRoleFactory.jcell_instance (StoreRoleFactory.jnew_0)))
  StoreRoleFactory.jcell_instance)
(defun StoreRoleFactory.jset_instance (value) (setq StoreRoleFactory.jcell_instance value))
(gv-define-simple-setter StoreRoleFactory.jstatic_instance StoreRoleFactory.jset_instance)

    
(defun StoreRoleFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StoreRoleFactory.jstatic_instance)))))

    
(defun StoreRoleFactory.jnew_0 ()
  (let ((this (make-instance 'StoreRoleFactory)))
    (StoreRoleFactory.jinit_0 this)
    this))

(defun StoreRoleFactory.jinit_0 (this)
    (setf (slot-value this 'f_roles) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_subscriberRoles) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_wholesaleRoles) (BasicArrayListD.jnew_0))
  (let (l_basicUserRoleFactory)
    (cl-block jreturn
        (setf l_basicUserRoleFactory (BasicUserRoleFactory.jm_getInstance_0))
        (jm_add_1 (JR.lexicalField this 'f_roles) (slot-value l_basicUserRoleFactory 'f_CUSTOMER))
        (jm_add_1 (JR.lexicalField this 'f_roles) (slot-value l_basicUserRoleFactory 'f_SUBSCRIBERCUSTOMER))
        (jm_add_1 (JR.lexicalField this 'f_roles) (slot-value l_basicUserRoleFactory 'f_WHOLESALECUSTOMER))
        (jm_add_1 (JR.lexicalField this 'f_subscriberRoles) (slot-value l_basicUserRoleFactory 'f_SUBSCRIBERCUSTOMER))
        (jm_add_1 (JR.lexicalField this 'f_wholesaleRoles) (slot-value l_basicUserRoleFactory 'f_WHOLESALECUSTOMER))))
  this)

    
(unless (fboundp 'jm_getRoles_0) (cl-defgeneric jm_getRoles_0 (this)))
(cl-defmethod jm_getRoles_0 ((this StoreRoleFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_roles)))))

    
(unless (fboundp 'jm_getSubscriberRoles_0) (cl-defgeneric jm_getSubscriberRoles_0 (this)))
(cl-defmethod jm_getSubscriberRoles_0 ((this StoreRoleFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_subscriberRoles)))))

    
(unless (fboundp 'jm_getWholesaleRoles_0) (cl-defgeneric jm_getWholesaleRoles_0 (this)))
(cl-defmethod jm_getWholesaleRoles_0 ((this StoreRoleFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_wholesaleRoles)))))


(JR.classPackage "StoreRoleFactory" "org.allbinary.business.user.role")

