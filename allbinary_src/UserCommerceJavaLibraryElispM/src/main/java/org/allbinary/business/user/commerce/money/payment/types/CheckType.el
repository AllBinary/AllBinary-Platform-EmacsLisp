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

(defclass CheckType (JObject)
  ((f_types :initform nil)))

    
(defun CheckType.jnew_0 ()
  (let ((this (make-instance 'CheckType)))
    (CheckType.jinit_0 this)
    this))

(defun CheckType.jinit_0 (this)
    (setf (slot-value this 'f_types) (vector "Check" "Money Order" "Cashiers Check"))
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "CheckType" "org.allbinary.business.user.commerce.money.payment.types")

