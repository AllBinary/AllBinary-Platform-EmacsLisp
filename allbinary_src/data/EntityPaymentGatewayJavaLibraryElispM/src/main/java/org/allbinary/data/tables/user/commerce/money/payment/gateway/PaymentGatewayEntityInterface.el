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
;;;; package org.allbinary.data.tables.user.commerce.money.payment.gateway

(defclass PaymentGatewayEntityInterface (JObject)
  ())

(JR.registerInterfaces (quote PaymentGatewayEntityInterface) (quote (BasicDataTableInterface )))

(defun PaymentGatewayEntityInterface.jnew_0 ()
  (let ((this (make-instance 'PaymentGatewayEntityInterface)))
    (PaymentGatewayEntityInterface.jinit_0 this)
    this))

(defun PaymentGatewayEntityInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getPaymentGatewayInterface_2) (cl-defgeneric jm_getPaymentGatewayInterface_2 (this p1 p2)))
(cl-defmethod jm_getPaymentGatewayInterface_2 ((this PaymentGatewayEntityInterface) l_storeName l_paymentType)
  (JR.throw (JR.newException "AbstractMethodError" "getPaymentGatewayInterface")))

    
(unless (fboundp 'jm_findPaymentTypeVectorByStore_1) (cl-defgeneric jm_findPaymentTypeVectorByStore_1 (this p1)))
(cl-defmethod jm_findPaymentTypeVectorByStore_1 ((this PaymentGatewayEntityInterface) l_storeName)
  (JR.throw (JR.newException "AbstractMethodError" "findPaymentTypeVectorByStore")))

    
(unless (fboundp 'jm_remove_2) (cl-defgeneric jm_remove_2 (this p1 p2)))
(cl-defmethod jm_remove_2 ((this PaymentGatewayEntityInterface) l_storeName l_paymentType)
  (JR.throw (JR.newException "AbstractMethodError" "remove")))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this PaymentGatewayEntityInterface) l_paymentGatewayInterface)
  (JR.throw (JR.newException "AbstractMethodError" "add")))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this PaymentGatewayEntityInterface) l_paymentGatewayInterface)
  (JR.throw (JR.newException "AbstractMethodError" "update")))
(JR.inheritStatics "PaymentGatewayEntityInterface" "BasicDataTableInterface")


(JR.classPackage "PaymentGatewayEntityInterface" "org.allbinary.data.tables.user.commerce.money.payment.gateway")

