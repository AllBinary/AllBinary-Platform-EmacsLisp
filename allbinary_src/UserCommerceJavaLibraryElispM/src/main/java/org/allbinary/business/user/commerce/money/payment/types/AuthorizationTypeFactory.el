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
;;;; package org.allbinary.business.user.commerce.money.payment.types

(defclass AuthorizationTypeFactory (JObject)
  ((f_NONE :initform nil)
   (f_VOICE :initform nil)
   (f_RETINAL :initform nil)
   (f_IMAGE :initform nil)
   (f_DNA :initform nil)
   (f_PRINT :initform nil)
   (f_CHIP :initform nil)))

(defvar AuthorizationTypeFactory.jcell_instance :jnone)
(defun AuthorizationTypeFactory.jstatic_instance ()
  (when (eq AuthorizationTypeFactory.jcell_instance :jnone) (setq AuthorizationTypeFactory.jcell_instance nil) (setq AuthorizationTypeFactory.jcell_instance (AuthorizationTypeFactory.jnew_0)))
  AuthorizationTypeFactory.jcell_instance)
(defun AuthorizationTypeFactory.jset_instance (value) (setq AuthorizationTypeFactory.jcell_instance value))
(gv-define-simple-setter AuthorizationTypeFactory.jstatic_instance AuthorizationTypeFactory.jset_instance)

(defun AuthorizationTypeFactory.jnew_0 ()
  (let ((this (make-instance 'AuthorizationTypeFactory)))
    (AuthorizationTypeFactory.jinit_0 this)
    this))

(defun AuthorizationTypeFactory.jinit_0 (this)
    (setf (slot-value this 'f_NONE) (AuthorizationType.jnew_1 "None"))
    (setf (slot-value this 'f_VOICE) (AuthorizationType.jnew_1 "Voice"))
    (setf (slot-value this 'f_RETINAL) (AuthorizationType.jnew_1 "Retinal"))
    (setf (slot-value this 'f_IMAGE) (AuthorizationType.jnew_1 "Image"))
    (setf (slot-value this 'f_DNA) (AuthorizationType.jnew_1 "DNA"))
    (setf (slot-value this 'f_PRINT) (AuthorizationType.jnew_1 "Print"))
    (setf (slot-value this 'f_CHIP) (AuthorizationType.jnew_1 "Chip"))
  this)

    
(defun AuthorizationTypeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AuthorizationTypeFactory.jstatic_instance)))))


(JR.classPackage "AuthorizationTypeFactory" "org.allbinary.business.user.commerce.money.payment.types")

