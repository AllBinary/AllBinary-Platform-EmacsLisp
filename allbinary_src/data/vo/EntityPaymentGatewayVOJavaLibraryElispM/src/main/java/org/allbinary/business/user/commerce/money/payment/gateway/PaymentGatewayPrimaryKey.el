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

(defclass PaymentGatewayPrimaryKey (JObject)
  ((f_storeName :initform nil)
   (f_name :initform nil)))

(JR.registerInterfaces (quote PaymentGatewayPrimaryKey) (quote (Serializable )))

    
(defun PaymentGatewayPrimaryKey.jnew_2 (l_storeName l_gatewayName)
  (let ((this (make-instance 'PaymentGatewayPrimaryKey)))
    (PaymentGatewayPrimaryKey.jinit_2 this l_storeName l_gatewayName)
    this))

(defun PaymentGatewayPrimaryKey.jinit_2 (this l_storeName l_gatewayName)
    
    
  (let ()
    (cl-block jreturn
        (jm_setStoreName_1 this l_storeName)
        (jm_setName_1 this l_gatewayName)))
  this)

    
(unless (fboundp 'jm_getStoreName_0) (cl-defgeneric jm_getStoreName_0 (this)))
(cl-defmethod jm_getStoreName_0 ((this PaymentGatewayPrimaryKey))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_storeName)))))

    
(unless (fboundp 'jm_setStoreName_1) (cl-defgeneric jm_setStoreName_1 (this p1)))
(cl-defmethod jm_setStoreName_1 ((this PaymentGatewayPrimaryKey) l_storeName)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeName) l_storeName))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this PaymentGatewayPrimaryKey))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this PaymentGatewayPrimaryKey) l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this PaymentGatewayPrimaryKey))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 "PaymentGatewayPrimaryKey"))
        (jm_append_1 l_stringBuffer (jm_getName_0 "StoreFront"))
        (jm_append_1 l_stringBuffer " =")
        (jm_append_1 l_stringBuffer (jm_getStoreName_0 this))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (jm_append_1 l_stringBuffer (jm_getName_0 "PaymentGateway"))
        (jm_append_1 l_stringBuffer "=")
        (jm_append_1 l_stringBuffer (jm_getName_0 this))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "PaymentGatewayPrimaryKey" "Serializable")


(JR.classPackage "PaymentGatewayPrimaryKey" "org.allbinary.business.user.commerce.money.payment.gateway")

