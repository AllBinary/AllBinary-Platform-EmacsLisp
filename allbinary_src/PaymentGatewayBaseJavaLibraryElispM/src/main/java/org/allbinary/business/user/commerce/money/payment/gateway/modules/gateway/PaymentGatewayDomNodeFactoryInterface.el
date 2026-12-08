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
;;;; package org.allbinary.business.user.commerce.money.payment.gateway.modules.gateway

(defclass PaymentGatewayDomNodeFactoryInterface (JObject)
  ())

(defun PaymentGatewayDomNodeFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'PaymentGatewayDomNodeFactoryInterface)))
    (PaymentGatewayDomNodeFactoryInterface.jinit_0 this)
    this))

(defun PaymentGatewayDomNodeFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this PaymentGatewayDomNodeFactoryInterface) l_paymentGatewayInterface)
  (JR.throw (JR.newException "AbstractMethodError" "getInstance")))


(JR.classPackage "PaymentGatewayDomNodeFactoryInterface" "org.allbinary.business.user.commerce.money.payment.gateway.modules.gateway")

