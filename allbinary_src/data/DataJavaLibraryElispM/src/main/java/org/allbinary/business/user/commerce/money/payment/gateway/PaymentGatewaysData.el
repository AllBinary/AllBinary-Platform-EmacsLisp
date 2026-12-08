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
;;;; package org.allbinary.business.user.commerce.money.payment.gateway

(defclass PaymentGatewaysData (JObject)
  ())

(defvar PaymentGatewaysData.jcell_NAME :jnone)
(defun PaymentGatewaysData.jstatic_NAME ()
  (when (eq PaymentGatewaysData.jcell_NAME :jnone) (setq PaymentGatewaysData.jcell_NAME nil) (setq PaymentGatewaysData.jcell_NAME "PAYMENTGATEWAYS_NAME"))
  PaymentGatewaysData.jcell_NAME)
(defun PaymentGatewaysData.jset_NAME (value) (setq PaymentGatewaysData.jcell_NAME value))
(gv-define-simple-setter PaymentGatewaysData.jstatic_NAME PaymentGatewaysData.jset_NAME)

    
(defun PaymentGatewaysData.jnew_0 ()
  (let ((this (make-instance 'PaymentGatewaysData)))
    (PaymentGatewaysData.jinit_0 this)
    this))

(defun PaymentGatewaysData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "PaymentGatewaysData" "org.allbinary.business.user.commerce.money.payment.gateway")

