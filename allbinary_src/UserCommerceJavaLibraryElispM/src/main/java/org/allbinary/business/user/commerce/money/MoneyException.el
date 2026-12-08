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
;;;; package org.allbinary.business.user.commerce.money

(defclass MoneyException (Exception)
  ())

    
(defun MoneyException.jnew_0 ()
  (let ((this (make-instance 'MoneyException)))
    (MoneyException.jinit_0 this)
    this))

(defun MoneyException.jinit_0 (this)
  (JR.superInit "Exception" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)
(JR.inheritStatics "MoneyException" "Exception")


(JR.classPackage "MoneyException" "org.allbinary.business.user.commerce.money")

