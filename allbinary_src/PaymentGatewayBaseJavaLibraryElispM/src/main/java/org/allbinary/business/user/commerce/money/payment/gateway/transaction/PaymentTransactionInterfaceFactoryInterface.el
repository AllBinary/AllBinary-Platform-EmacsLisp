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

(defclass PaymentTransactionInterfaceFactoryInterface (JObject)
  ())

(defun PaymentTransactionInterfaceFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'PaymentTransactionInterfaceFactoryInterface)))
    (PaymentTransactionInterfaceFactoryInterface.jinit_0 this)
    this))

(defun PaymentTransactionInterfaceFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this PaymentTransactionInterfaceFactoryInterface) l_orderHistory)
  (JR.throw (JR.newException "AbstractMethodError" "getInstance")))

    
(unless (fboundp 'jm_getSaleTransaction_1) (cl-defgeneric jm_getSaleTransaction_1 (this p1)))
(cl-defmethod jm_getSaleTransaction_1 ((this PaymentTransactionInterfaceFactoryInterface) l_tenderType)
  (JR.throw (JR.newException "AbstractMethodError" "getSaleTransaction")))

    
(unless (fboundp 'jm_getCreditTransaction_1) (cl-defgeneric jm_getCreditTransaction_1 (this p1)))
(cl-defmethod jm_getCreditTransaction_1 ((this PaymentTransactionInterfaceFactoryInterface) l_tenderType)
  (JR.throw (JR.newException "AbstractMethodError" "getCreditTransaction")))

    
(unless (fboundp 'jm_getAuthorizationTransaction_1) (cl-defgeneric jm_getAuthorizationTransaction_1 (this p1)))
(cl-defmethod jm_getAuthorizationTransaction_1 ((this PaymentTransactionInterfaceFactoryInterface) l_tenderType)
  (JR.throw (JR.newException "AbstractMethodError" "getAuthorizationTransaction")))

    
(unless (fboundp 'jm_getCaptureDelayedTransaction_1) (cl-defgeneric jm_getCaptureDelayedTransaction_1 (this p1)))
(cl-defmethod jm_getCaptureDelayedTransaction_1 ((this PaymentTransactionInterfaceFactoryInterface) l_tenderType)
  (JR.throw (JR.newException "AbstractMethodError" "getCaptureDelayedTransaction")))

    
(unless (fboundp 'jm_getVoidTransaction_1) (cl-defgeneric jm_getVoidTransaction_1 (this p1)))
(cl-defmethod jm_getVoidTransaction_1 ((this PaymentTransactionInterfaceFactoryInterface) l_tenderType)
  (JR.throw (JR.newException "AbstractMethodError" "getVoidTransaction")))

    
(unless (fboundp 'jm_getInquiryTransaction_1) (cl-defgeneric jm_getInquiryTransaction_1 (this p1)))
(cl-defmethod jm_getInquiryTransaction_1 ((this PaymentTransactionInterfaceFactoryInterface) l_tenderType)
  (JR.throw (JR.newException "AbstractMethodError" "getInquiryTransaction")))


(JR.classPackage "PaymentTransactionInterfaceFactoryInterface" "org.allbinary.business.user.commerce.money.payment.gateway.transaction")

