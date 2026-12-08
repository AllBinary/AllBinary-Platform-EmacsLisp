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

(defclass PaymentGatewayPageData (JObject)
  ((f_MAKEPAYMENT :initform nil)
   (f_CHECKOUT :initform nil)
   (f_SHIPPING :initform nil)
   (f_SHIPPINGADDRESS :initform nil)
   (f_SHIPPINGADDRESSACTION :initform nil)
   (f_BILLINGADDRESS :initform nil)
   (f_PAYMENT :initform nil)
   (f_AUTHORIZE :initform nil)
   (f_FINISH :initform nil)))

(defvar PaymentGatewayPageData.jcell_EXTENSION :jnone)
(defun PaymentGatewayPageData.jstatic_EXTENSION ()
  (when (eq PaymentGatewayPageData.jcell_EXTENSION :jnone) (setq PaymentGatewayPageData.jcell_EXTENSION nil) (setq PaymentGatewayPageData.jcell_EXTENSION ".jsp"))
  PaymentGatewayPageData.jcell_EXTENSION)
(defun PaymentGatewayPageData.jset_EXTENSION (value) (setq PaymentGatewayPageData.jcell_EXTENSION value))
(gv-define-simple-setter PaymentGatewayPageData.jstatic_EXTENSION PaymentGatewayPageData.jset_EXTENSION)

(defvar PaymentGatewayPageData.jcell_NAME :jnone)
(defun PaymentGatewayPageData.jstatic_NAME ()
  (when (eq PaymentGatewayPageData.jcell_NAME :jnone) (setq PaymentGatewayPageData.jcell_NAME nil) (setq PaymentGatewayPageData.jcell_NAME (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
  PaymentGatewayPageData.jcell_NAME)
(defun PaymentGatewayPageData.jset_NAME (value) (setq PaymentGatewayPageData.jcell_NAME value))
(gv-define-simple-setter PaymentGatewayPageData.jstatic_NAME PaymentGatewayPageData.jset_NAME)

(defvar PaymentGatewayPageData.jcell_FORWARDMAKEPAYMENT :jnone)
(defun PaymentGatewayPageData.jstatic_FORWARDMAKEPAYMENT ()
  (when (eq PaymentGatewayPageData.jcell_FORWARDMAKEPAYMENT :jnone) (setq PaymentGatewayPageData.jcell_FORWARDMAKEPAYMENT nil) (setq PaymentGatewayPageData.jcell_FORWARDMAKEPAYMENT "MakePayment.jsp"))
  PaymentGatewayPageData.jcell_FORWARDMAKEPAYMENT)
(defun PaymentGatewayPageData.jset_FORWARDMAKEPAYMENT (value) (setq PaymentGatewayPageData.jcell_FORWARDMAKEPAYMENT value))
(gv-define-simple-setter PaymentGatewayPageData.jstatic_FORWARDMAKEPAYMENT PaymentGatewayPageData.jset_FORWARDMAKEPAYMENT)

(defvar PaymentGatewayPageData.jcell_PAYMENTOPTIONS :jnone)
(defun PaymentGatewayPageData.jstatic_PAYMENTOPTIONS ()
  (when (eq PaymentGatewayPageData.jcell_PAYMENTOPTIONS :jnone) (setq PaymentGatewayPageData.jcell_PAYMENTOPTIONS nil) (setq PaymentGatewayPageData.jcell_PAYMENTOPTIONS (JR.concat "PaymentOptions" (PaymentGatewayPageData.jstatic_EXTENSION))))
  PaymentGatewayPageData.jcell_PAYMENTOPTIONS)
(defun PaymentGatewayPageData.jset_PAYMENTOPTIONS (value) (setq PaymentGatewayPageData.jcell_PAYMENTOPTIONS value))
(gv-define-simple-setter PaymentGatewayPageData.jstatic_PAYMENTOPTIONS PaymentGatewayPageData.jset_PAYMENTOPTIONS)

(defvar PaymentGatewayPageData.jcell_STARTCHECKOUT :jnone)
(defun PaymentGatewayPageData.jstatic_STARTCHECKOUT ()
  (when (eq PaymentGatewayPageData.jcell_STARTCHECKOUT :jnone) (setq PaymentGatewayPageData.jcell_STARTCHECKOUT nil) (setq PaymentGatewayPageData.jcell_STARTCHECKOUT (JR.concat "StartCheckout" (PaymentGatewayPageData.jstatic_EXTENSION))))
  PaymentGatewayPageData.jcell_STARTCHECKOUT)
(defun PaymentGatewayPageData.jset_STARTCHECKOUT (value) (setq PaymentGatewayPageData.jcell_STARTCHECKOUT value))
(gv-define-simple-setter PaymentGatewayPageData.jstatic_STARTCHECKOUT PaymentGatewayPageData.jset_STARTCHECKOUT)

    
(defun PaymentGatewayPageData.jnew_2 (l_location l_paymentMethod)
  (let ((this (make-instance 'PaymentGatewayPageData)))
    (PaymentGatewayPageData.jinit_2 this l_location l_paymentMethod)
    this))

(defun PaymentGatewayPageData.jinit_2 (this l_location l_paymentMethod)
    
    
    
    
    
    
    
    
    
  (let (l_paymentMethodString l_stringBuffer)
    (cl-block jreturn
        (setf l_paymentMethodString (JR.concat (PaymentGatewayPageData.jstatic_NAME) l_paymentMethod))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer l_location)
        (jm_append_1 l_stringBuffer "MakePayment")
        (jm_append_1 l_stringBuffer (PaymentGatewayPageData.jstatic_EXTENSION))
        (setf (JR.lexicalField this 'f_MAKEPAYMENT) (jm_toString_0 l_stringBuffer))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer l_paymentMethodString)
        (jm_append_1 l_stringBuffer "Checkout")
        (jm_append_1 l_stringBuffer (PaymentGatewayPageData.jstatic_EXTENSION))
        (setf (JR.lexicalField this 'f_CHECKOUT) (jm_toString_0 l_stringBuffer))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer l_paymentMethodString)
        (jm_append_1 l_stringBuffer "Shipping")
        (jm_append_1 l_stringBuffer (PaymentGatewayPageData.jstatic_EXTENSION))
        (setf (JR.lexicalField this 'f_SHIPPING) (jm_toString_0 l_stringBuffer))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer l_paymentMethodString)
        (jm_append_1 l_stringBuffer "ShippingAddress")
        (jm_append_1 l_stringBuffer (PaymentGatewayPageData.jstatic_EXTENSION))
        (setf (JR.lexicalField this 'f_SHIPPINGADDRESS) (jm_toString_0 l_stringBuffer))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer l_paymentMethodString)
        (jm_append_1 l_stringBuffer "ShippingAddressAction")
        (jm_append_1 l_stringBuffer (PaymentGatewayPageData.jstatic_EXTENSION))
        (setf (JR.lexicalField this 'f_SHIPPINGADDRESSACTION) (jm_toString_0 l_stringBuffer))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer l_paymentMethodString)
        (jm_append_1 l_stringBuffer "BillingAddress")
        (jm_append_1 l_stringBuffer (PaymentGatewayPageData.jstatic_EXTENSION))
        (setf (JR.lexicalField this 'f_BILLINGADDRESS) (jm_toString_0 l_stringBuffer))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer l_paymentMethodString)
        (jm_append_1 l_stringBuffer "Payment")
        (jm_append_1 l_stringBuffer (PaymentGatewayPageData.jstatic_EXTENSION))
        (setf (JR.lexicalField this 'f_PAYMENT) (jm_toString_0 l_stringBuffer))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer l_paymentMethodString)
        (jm_append_1 l_stringBuffer "Authorize")
        (jm_append_1 l_stringBuffer (PaymentGatewayPageData.jstatic_EXTENSION))
        (setf (JR.lexicalField this 'f_AUTHORIZE) (jm_toString_0 l_stringBuffer))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer l_paymentMethodString)
        (jm_append_1 l_stringBuffer "PaymentFinish")
        (jm_append_1 l_stringBuffer (PaymentGatewayPageData.jstatic_EXTENSION))
        (setf (JR.lexicalField this 'f_FINISH) (jm_toString_0 l_stringBuffer))))
  this)


(JR.classPackage "PaymentGatewayPageData" "org.allbinary.business.user.commerce.money.payment.gateway")

