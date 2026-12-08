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

(defclass PaymentGatewayMapping (JObject)
  ((f_paymentGatewayInterface :initform nil)))

(JR.registerInterfaces (quote PaymentGatewayMapping) (quote (TableMappingInterface )))

    
(defun PaymentGatewayMapping.jnew_1 (l_paymentGatewayInterface)
  (let ((this (make-instance 'PaymentGatewayMapping)))
    (PaymentGatewayMapping.jinit_1 this l_paymentGatewayInterface)
    this))

(defun PaymentGatewayMapping.jinit_1 (this l_paymentGatewayInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_paymentGatewayInterface) l_paymentGatewayInterface)))
  this)

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this PaymentGatewayMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toHashMap_1 (JR.lexicalField this 'f_paymentGatewayInterface) nil)))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this PaymentGatewayMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toVector_1 (JR.lexicalField this 'f_paymentGatewayInterface) nil)))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this PaymentGatewayMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getKey_0 (JR.lexicalField this 'f_paymentGatewayInterface))))))
(JR.inheritStatics "PaymentGatewayMapping" "TableMappingInterface")


(JR.classPackage "PaymentGatewayMapping" "org.allbinary.business.user.commerce.money.payment.gateway")

