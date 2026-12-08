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

(defclass TransactionTypeFactory (JObject)
  ((f_SALE :initform nil)
   (f_CREDIT :initform nil)
   (f_AUTHORIZATION :initform nil)
   (f_DELAYEDCAPTURE :initform nil)
   (f_VOID :initform nil)
   (f_INQUIRY :initform nil)))

(defvar TransactionTypeFactory.jcell_instance :jnone)
(defun TransactionTypeFactory.jstatic_instance ()
  (when (eq TransactionTypeFactory.jcell_instance :jnone) (setq TransactionTypeFactory.jcell_instance nil) (setq TransactionTypeFactory.jcell_instance (TransactionTypeFactory.jnew_0)))
  TransactionTypeFactory.jcell_instance)
(defun TransactionTypeFactory.jset_instance (value) (setq TransactionTypeFactory.jcell_instance value))
(gv-define-simple-setter TransactionTypeFactory.jstatic_instance TransactionTypeFactory.jset_instance)

(defun TransactionTypeFactory.jnew_0 ()
  (let ((this (make-instance 'TransactionTypeFactory)))
    (TransactionTypeFactory.jinit_0 this)
    this))

(defun TransactionTypeFactory.jinit_0 (this)
    (setf (slot-value this 'f_SALE) (TransactionType.jnew_1 "Sale"))
    (setf (slot-value this 'f_CREDIT) (TransactionType.jnew_1 "Credit"))
    (setf (slot-value this 'f_AUTHORIZATION) (TransactionType.jnew_1 "Authorization"))
    (setf (slot-value this 'f_DELAYEDCAPTURE) (TransactionType.jnew_1 "Delayed Capture"))
    (setf (slot-value this 'f_VOID) (TransactionType.jnew_1 "Void"))
    (setf (slot-value this 'f_INQUIRY) (TransactionType.jnew_1 "Inquiry"))
  this)

    
(defun TransactionTypeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransactionTypeFactory.jstatic_instance)))))


(JR.classPackage "TransactionTypeFactory" "org.allbinary.business.user.commerce.money.payment.types")

