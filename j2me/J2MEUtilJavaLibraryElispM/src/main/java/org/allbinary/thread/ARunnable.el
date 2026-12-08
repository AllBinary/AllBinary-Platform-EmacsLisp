;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.thread

(defclass ARunnable (JObject)
  ())

(JR.registerInterfaces (quote ARunnable) (quote (Runnable )))

(defun ARunnable.jnew_0 ()
  (let ((this (make-instance 'ARunnable)))
    (ARunnable.jinit_0 this)
    this))

(defun ARunnable.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this ARunnable))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "ARunnable" "Runnable")


(JR.classPackage "ARunnable" "org.allbinary.thread")

