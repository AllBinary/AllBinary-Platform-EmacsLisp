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
;;;; package org.allbinary.business.user.commerce.money.payment.transaction

(defclass PaymentTransactionData (JObject)
  ())

(defvar PaymentTransactionData.jcell_NAME :jnone)
(defun PaymentTransactionData.jstatic_NAME ()
  (when (eq PaymentTransactionData.jcell_NAME :jnone) (setq PaymentTransactionData.jcell_NAME nil) (setq PaymentTransactionData.jcell_NAME "PAYMENTTRANSACTION_NAME"))
  PaymentTransactionData.jcell_NAME)
(defun PaymentTransactionData.jset_NAME (value) (setq PaymentTransactionData.jcell_NAME value))
(gv-define-simple-setter PaymentTransactionData.jstatic_NAME PaymentTransactionData.jset_NAME)

    
(defun PaymentTransactionData.jnew_0 ()
  (let ((this (make-instance 'PaymentTransactionData)))
    (PaymentTransactionData.jinit_0 this)
    this))

(defun PaymentTransactionData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "PaymentTransactionData" "org.allbinary.business.user.commerce.money.payment.transaction")

