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

(defclass NullPriorityRunnable (JObject)
  ())

(JR.registerInterfaces (quote NullPriorityRunnable) (quote (PriorityRunnable )))

(defun NullPriorityRunnable.jnew_0 ()
  (let ((this (make-instance 'NullPriorityRunnable)))
    (NullPriorityRunnable.jinit_0 this)
    this))

(defun NullPriorityRunnable.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getPriority_0) (cl-defgeneric jm_getPriority_0 (this)))
(cl-defmethod jm_getPriority_0 ((this NullPriorityRunnable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_isDone_0) (cl-defgeneric jm_isDone_0 (this)))
(cl-defmethod jm_isDone_0 ((this NullPriorityRunnable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this NullPriorityRunnable))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this NullPriorityRunnable))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullPriorityRunnable" "PriorityRunnable")


(JR.classPackage "NullPriorityRunnable" "org.allbinary.thread")

