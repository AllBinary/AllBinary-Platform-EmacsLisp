;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2026 AllBinary 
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
;;;; package org.allbinary.logic.communication.log

(defclass ExceptionFactory (JObject)
  ())

(defun ExceptionFactory.jnew_0 ()
  (let ((this (make-instance 'ExceptionFactory)))
    (ExceptionFactory.jinit_0 this)
    this))

(defun ExceptionFactory.jinit_0 (this)
  this)

    
(defun ExceptionFactory.jm_createThrowable_1 (l_message)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.newException "Throwable" l_message)))))


(JR.classPackage "ExceptionFactory" "org.allbinary.logic.communication.log")

