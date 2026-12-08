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

(defclass TenderTypeFactory (JObject)
  ((f_CREDITCARD :initform nil)
   (f_CHECK :initform nil)
   (f_ACH :initform nil)))

(defvar TenderTypeFactory.jcell_instance :jnone)
(defun TenderTypeFactory.jstatic_instance ()
  (when (eq TenderTypeFactory.jcell_instance :jnone) (setq TenderTypeFactory.jcell_instance nil) (setq TenderTypeFactory.jcell_instance (TenderTypeFactory.jnew_0)))
  TenderTypeFactory.jcell_instance)
(defun TenderTypeFactory.jset_instance (value) (setq TenderTypeFactory.jcell_instance value))
(gv-define-simple-setter TenderTypeFactory.jstatic_instance TenderTypeFactory.jset_instance)

(defun TenderTypeFactory.jnew_0 ()
  (let ((this (make-instance 'TenderTypeFactory)))
    (TenderTypeFactory.jinit_0 this)
    this))

(defun TenderTypeFactory.jinit_0 (this)
    (setf (slot-value this 'f_CREDITCARD) (TenderType.jnew_1 "Credit Card"))
    (setf (slot-value this 'f_CHECK) (TenderType.jnew_1 "Check"))
    (setf (slot-value this 'f_ACH) (TenderType.jnew_1 "Ach"))
  this)

    
(defun TenderTypeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TenderTypeFactory.jstatic_instance)))))


(JR.classPackage "TenderTypeFactory" "org.allbinary.business.user.commerce.money.payment.types")

