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
;;;; package org.allbinary.business.user.commerce.money.payment.gateway.transaction

(defclass PaymentTransactionInterface (JObject)
  ())

(JR.registerInterfaces (quote PaymentTransactionInterface) (quote (TableMappingInterface DomNodeInterface )))

(defun PaymentTransactionInterface.jnew_0 ()
  (let ((this (make-instance 'PaymentTransactionInterface)))
    (PaymentTransactionInterface.jinit_0 this)
    this))

(defun PaymentTransactionInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getOrderHistory_0) (cl-defgeneric jm_getOrderHistory_0 (this)))
(cl-defmethod jm_getOrderHistory_0 ((this PaymentTransactionInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getOrderHistory")))
(JR.inheritStatics "PaymentTransactionInterface" "TableMappingInterface")
(JR.inheritStatics "PaymentTransactionInterface" "DomNodeInterface")


(JR.classPackage "PaymentTransactionInterface" "org.allbinary.business.user.commerce.money.payment.gateway.transaction")

