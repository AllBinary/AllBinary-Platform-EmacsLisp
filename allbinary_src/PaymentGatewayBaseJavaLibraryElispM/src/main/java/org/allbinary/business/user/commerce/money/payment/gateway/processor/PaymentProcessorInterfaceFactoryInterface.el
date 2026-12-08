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
;;;; package org.allbinary.business.user.commerce.money.payment.gateway.processor

(defclass PaymentProcessorInterfaceFactoryInterface (JObject)
  ())

(defun PaymentProcessorInterfaceFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'PaymentProcessorInterfaceFactoryInterface)))
    (PaymentProcessorInterfaceFactoryInterface.jinit_0 this)
    this))

(defun PaymentProcessorInterfaceFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this PaymentProcessorInterfaceFactoryInterface) l_transformInfoInterface l_paymentTransactionInterface)
  (JR.throw (JR.newException "AbstractMethodError" "getInstance")))


(JR.classPackage "PaymentProcessorInterfaceFactoryInterface" "org.allbinary.business.user.commerce.money.payment.gateway.processor")

