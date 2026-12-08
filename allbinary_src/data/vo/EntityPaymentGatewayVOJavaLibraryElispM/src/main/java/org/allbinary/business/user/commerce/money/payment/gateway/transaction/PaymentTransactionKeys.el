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

(defclass PaymentTransactionKeys (JObject)
  ((f_key :initform nil)))

    
(defun PaymentTransactionKeys.jnew_1 (l_value)
  (let ((this (make-instance 'PaymentTransactionKeys)))
    (PaymentTransactionKeys.jinit_1 this l_value)
    this))

(defun PaymentTransactionKeys.jinit_1 (this l_value)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_key) l_value)))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this PaymentTransactionKeys))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_key)))))


(JR.classPackage "PaymentTransactionKeys" "org.allbinary.business.user.commerce.money.payment.gateway.transaction")

