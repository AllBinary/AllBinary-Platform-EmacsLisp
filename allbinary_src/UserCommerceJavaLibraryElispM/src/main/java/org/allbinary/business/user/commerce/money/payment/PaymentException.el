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

(defclass PaymentException (Exception)
  ())

    
(defun PaymentException.jnew_1 (l_error)
  (let ((this (make-instance 'PaymentException)))
    (PaymentException.jinit_1 this l_error)
    this))

(defun PaymentException.jinit_1 (this l_error)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Exception" 1 this l_error) nil)))
  this)
(JR.inheritStatics "PaymentException" "Exception")


(JR.classPackage "PaymentException" "org.allbinary.business.user.commerce.money.payment")

