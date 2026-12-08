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
;;;; package views.admin.payment.gateway

(defclass PaymentGatewayViewAbstract (TransformInfoHttpComposite)
  ((f_paymentGatewayPrimaryKey :initform nil)))

    
(defun PaymentGatewayViewAbstract.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'PaymentGatewayViewAbstract)))
    (PaymentGatewayViewAbstract.jinit_1 this l_transformInfoInterface)
    this))

(defun PaymentGatewayViewAbstract.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfoHttpComposite" 1 this l_transformInfoInterface)
     nil)
        (jm_getFormData_1 this (jm_getRequest_0 (jm_getPageContext_0 this)))))
  this)

    
(unless (fboundp 'jm_getFormData_1) (cl-defgeneric jm_getFormData_1 (this p1)))
(cl-defmethod jm_getFormData_1 ((this PaymentGatewayViewAbstract) l_request)
  (let (l_storeName l_gatewayName)
    (cl-block jreturn
        (setf l_storeName (jm_getStoreName_0 (jm_getWeblisketSession_0 this)))
        (setf l_gatewayName (jm_getParameter_1 l_request (JR.toString (PaymentGatewayData.jstatic_NAME))))
        (jm_setPaymentGatewayPrimaryKey_1 this (PaymentGatewayPrimaryKey.jnew_2 l_storeName l_gatewayName)))))

    
(unless (fboundp 'jm_getPaymentGatewayPrimaryKey_0) (cl-defgeneric jm_getPaymentGatewayPrimaryKey_0 (this)))
(cl-defmethod jm_getPaymentGatewayPrimaryKey_0 ((this PaymentGatewayViewAbstract))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_paymentGatewayPrimaryKey)))))

    
(unless (fboundp 'jm_setPaymentGatewayPrimaryKey_1) (cl-defgeneric jm_setPaymentGatewayPrimaryKey_1 (this p1)))
(cl-defmethod jm_setPaymentGatewayPrimaryKey_1 ((this PaymentGatewayViewAbstract) l_paymentGatewayPrimaryKey)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_paymentGatewayPrimaryKey) l_paymentGatewayPrimaryKey))))
(JR.inheritStatics "PaymentGatewayViewAbstract" "TransformInfoHttpComposite")


(JR.classPackage "PaymentGatewayViewAbstract" "views.admin.payment.gateway")

