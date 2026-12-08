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
;;;; package org.allbinary.business.init

(defclass InitException (Exception)
  ())

    
(defun InitException.jnew_0 ()
  (let ((this (make-instance 'InitException)))
    (InitException.jinit_0 this)
    this))

(defun InitException.jinit_0 (this)
  (JR.superInit "Exception" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun InitException.jnew_1 (l_msg)
  (let ((this (make-instance 'InitException)))
    (InitException.jinit_1 this l_msg)
    this))

(defun InitException.jinit_1 (this l_msg)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Exception" 1 this l_msg) nil)))
  this)
(JR.inheritStatics "InitException" "Exception")


(JR.classPackage "InitException" "org.allbinary.business.init")

