;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass PriorityRunnable (JObject)
  ())

(JR.registerInterfaces (quote PriorityRunnable) (quote (Runnable )))

(defun PriorityRunnable.jnew_0 ()
  (let ((this (make-instance 'PriorityRunnable)))
    (PriorityRunnable.jinit_0 this)
    this))

(defun PriorityRunnable.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getPriority_0) (cl-defgeneric jm_getPriority_0 (this)))
(cl-defmethod jm_getPriority_0 ((this PriorityRunnable))
  (JR.throw (JR.newException "AbstractMethodError" "getPriority")))

    
(unless (fboundp 'jm_isDone_0) (cl-defgeneric jm_isDone_0 (this)))
(cl-defmethod jm_isDone_0 ((this PriorityRunnable))
  (JR.throw (JR.newException "AbstractMethodError" "isDone")))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this PriorityRunnable))
  (JR.throw (JR.newException "AbstractMethodError" "reset")))
(JR.inheritStatics "PriorityRunnable" "Runnable")


(JR.classPackage "PriorityRunnable" "org.allbinary.thread")

