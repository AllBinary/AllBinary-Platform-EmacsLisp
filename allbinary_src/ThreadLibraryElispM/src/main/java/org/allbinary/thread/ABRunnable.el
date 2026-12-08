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

(defclass ABRunnable (JObject)
  ((f_running :initform nil)))

(JR.registerInterfaces (quote ABRunnable) (quote (RunnableInterface )))

(defun ABRunnable.jnew_0 ()
  (let ((this (make-instance 'ABRunnable)))
    (ABRunnable.jinit_0 this)
    this))

(defun ABRunnable.jinit_0 (this)
    (setf (slot-value this 'f_running) nil)
  this)

    
(unless (fboundp 'jm_setThread_1) (cl-defgeneric jm_setThread_1 (this p1)))
(cl-defmethod jm_setThread_1 ((this ABRunnable) l_thread)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this ABRunnable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_running)))))

    
(unless (fboundp 'jm_setRunning_1) (cl-defgeneric jm_setRunning_1 (this p1)))
(cl-defmethod jm_setRunning_1 ((this ABRunnable) l_running)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_running) l_running))))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this ABRunnable))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this ABRunnable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))
(JR.inheritStatics "ABRunnable" "RunnableInterface")


(JR.classPackage "ABRunnable" "org.allbinary.thread")

