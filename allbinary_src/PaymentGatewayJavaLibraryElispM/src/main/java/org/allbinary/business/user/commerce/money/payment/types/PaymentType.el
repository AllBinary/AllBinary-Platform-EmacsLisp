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

(defclass PaymentType (JObject)
  ((f_basicPaymentType :initform nil)
   (f_paymentTransactionInterfaceFactoryInterface :initform nil)
   (f_paymentProcessorInterfaceFactoryInterface :initform nil)))

    
(defun PaymentType.jnew_1 (l_basicPaymentType)
  (let ((this (make-instance 'PaymentType)))
    (PaymentType.jinit_1 this l_basicPaymentType)
    this))

(defun PaymentType.jinit_1 (this l_basicPaymentType)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicPaymentType) l_basicPaymentType)
        (setf (JR.lexicalField this 'f_paymentTransactionInterfaceFactoryInterface) nil)
        (setf (JR.lexicalField this 'f_paymentProcessorInterfaceFactoryInterface) nil)
        (jm_add_1 (PaymentTypeUtil.jm_getInstance_0) this)))
  this)

    
(defun PaymentType.jnew_3 (l_basicPaymentType l_paymentTransactionInterfaceFactoryInterface l_paymentProcessorInterfaceFactoryInterface)
  (let ((this (make-instance 'PaymentType)))
    (PaymentType.jinit_3 this l_basicPaymentType l_paymentTransactionInterfaceFactoryInterface l_paymentProcessorInterfaceFactoryInterface)
    this))

(defun PaymentType.jinit_3 (this l_basicPaymentType l_paymentTransactionInterfaceFactoryInterface l_paymentProcessorInterfaceFactoryInterface)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicPaymentType) l_basicPaymentType)
        (setf (JR.lexicalField this 'f_paymentTransactionInterfaceFactoryInterface) l_paymentTransactionInterfaceFactoryInterface)
        (setf (JR.lexicalField this 'f_paymentProcessorInterfaceFactoryInterface) l_paymentProcessorInterfaceFactoryInterface)
        (jm_add_1 (PaymentTypeUtil.jm_getInstance_0) this)))
  this)

    
(unless (fboundp 'jm_getPaymentTransactionInterfaceFactoryInterface_0) (cl-defgeneric jm_getPaymentTransactionInterfaceFactoryInterface_0 (this)))
(cl-defmethod jm_getPaymentTransactionInterfaceFactoryInterface_0 ((this PaymentType))
  (let ()
    (cl-block jreturn
        (if (null (JR.lexicalField this 'f_paymentTransactionInterfaceFactoryInterface))
            (progn
            (JR.throw (JR.newException "Exception" "PaymentTransactionInterfaceFactoryInterface is Null"))))
        (cl-return-from jreturn (JR.lexicalField this 'f_paymentTransactionInterfaceFactoryInterface)))))

    
(unless (fboundp 'jm_getPaymentProcessorInterfaceFactoryInterface_0) (cl-defgeneric jm_getPaymentProcessorInterfaceFactoryInterface_0 (this)))
(cl-defmethod jm_getPaymentProcessorInterfaceFactoryInterface_0 ((this PaymentType))
  (let ()
    (cl-block jreturn
        (if (null (JR.lexicalField this 'f_paymentProcessorInterfaceFactoryInterface))
            (progn
            (JR.throw (JR.newException "Exception" "PaymentProcessorInterfaceFactoryInterface is Null"))))
        (cl-return-from jreturn (JR.lexicalField this 'f_paymentProcessorInterfaceFactoryInterface)))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this PaymentType))
  (let (l_vector)
    (cl-block jreturn
        (setf l_vector (BasicArrayListD.jnew_0))
        (jm_addAllList_1 l_vector (jm_toVector_0 (jm_getBasicPaymentType_0 this)))
        (if (not (null (JR.lexicalField this 'f_paymentTransactionInterfaceFactoryInterface)))
            (progn
            (jm_add_1 l_vector (JR.className (JR.lexicalField this 'f_paymentTransactionInterfaceFactoryInterface)))))
        (if (not (null (JR.lexicalField this 'f_paymentProcessorInterfaceFactoryInterface)))
            (progn
            (jm_add_1 l_vector (JR.className (JR.lexicalField this 'f_paymentProcessorInterfaceFactoryInterface)))))
        (cl-return-from jreturn l_vector))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this PaymentType))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_putAll_1 l_hashMap (jm_toHashMap_0 (jm_getBasicPaymentType_0 this)))
        (if (not (null (JR.lexicalField this 'f_paymentTransactionInterfaceFactoryInterface)))
            (progn
            (jm_put_2 l_hashMap (JR.toString (PaymentGatewayData.jstatic_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE)) (JR.className (JR.lexicalField this 'f_paymentTransactionInterfaceFactoryInterface)))))
        (if (not (null (JR.lexicalField this 'f_paymentProcessorInterfaceFactoryInterface)))
            (progn
            (jm_put_2 l_hashMap (JR.toString (PaymentGatewayData.jstatic_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE)) (JR.className (JR.lexicalField this 'f_paymentProcessorInterfaceFactoryInterface)))))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_getBasicPaymentType_0) (cl-defgeneric jm_getBasicPaymentType_0 (this)))
(cl-defmethod jm_getBasicPaymentType_0 ((this PaymentType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basicPaymentType)))))


(JR.classPackage "PaymentType" "org.allbinary.business.user.commerce.money.payment.types")

