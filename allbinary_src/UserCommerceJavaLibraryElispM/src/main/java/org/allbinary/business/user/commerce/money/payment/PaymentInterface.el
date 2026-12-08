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
;;;; package org.allbinary.business.user.commerce.money.payment

(defclass PaymentInterface (JObject)
  ())

(defun PaymentInterface.jnew_0 ()
  (let ((this (make-instance 'PaymentInterface)))
    (PaymentInterface.jinit_0 this)
    this))

(defun PaymentInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this PaymentInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setName")))

    
(unless (fboundp 'jm_setType_1) (cl-defgeneric jm_setType_1 (this p1)))
(cl-defmethod jm_setType_1 ((this PaymentInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setType")))

    
(unless (fboundp 'jm_setExpiration_1) (cl-defgeneric jm_setExpiration_1 (this p1)))
(cl-defmethod jm_setExpiration_1 ((this PaymentInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setExpiration")))

    
(unless (fboundp 'jm_setNumber_1) (cl-defgeneric jm_setNumber_1 (this p1)))
(cl-defmethod jm_setNumber_1 ((this PaymentInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setNumber")))

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this PaymentInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getId")))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this PaymentInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this PaymentInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getType")))

    
(unless (fboundp 'jm_getExpiration_0) (cl-defgeneric jm_getExpiration_0 (this)))
(cl-defmethod jm_getExpiration_0 ((this PaymentInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getExpiration")))

    
(unless (fboundp 'jm_getEncryption_0) (cl-defgeneric jm_getEncryption_0 (this)))
(cl-defmethod jm_getEncryption_0 ((this PaymentInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getEncryption")))

    
(unless (fboundp 'jm_getNumber_0) (cl-defgeneric jm_getNumber_0 (this)))
(cl-defmethod jm_getNumber_0 ((this PaymentInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getNumber")))

    
(unless (fboundp 'jm_getLastFour_0) (cl-defgeneric jm_getLastFour_0 (this)))
(cl-defmethod jm_getLastFour_0 ((this PaymentInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getLastFour")))

    
(unless (fboundp 'jm_isDefault_0) (cl-defgeneric jm_isDefault_0 (this)))
(cl-defmethod jm_isDefault_0 ((this PaymentInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isDefault")))


(JR.classPackage "PaymentInterface" "org.allbinary.business.user.commerce.money.payment")

