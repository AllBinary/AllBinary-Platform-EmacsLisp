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

(defclass PaymentProcessorInterface (JObject)
  ())

(JR.registerInterfaces (quote PaymentProcessorInterface) (quote (DomNodeInterface )))

(defun PaymentProcessorInterface.jnew_0 ()
  (let ((this (make-instance 'PaymentProcessorInterface)))
    (PaymentProcessorInterface.jinit_0 this)
    this))

(defun PaymentProcessorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this PaymentProcessorInterface))
  (JR.throw (JR.newException "AbstractMethodError" "process")))
(JR.inheritStatics "PaymentProcessorInterface" "DomNodeInterface")


(JR.classPackage "PaymentProcessorInterface" "org.allbinary.business.user.commerce.money.payment.gateway.processor")

