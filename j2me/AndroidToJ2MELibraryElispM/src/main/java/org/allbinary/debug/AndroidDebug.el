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
;;;; package org.allbinary.debug

(defclass AndroidDebug (JObject)
  ((f_startTime :initform 0)
   (f_running :initform nil)
   (f_bufferSize :initform 0)))

(JR.registerInterfaces (quote AndroidDebug) (quote (DebugInterface )))

(defun AndroidDebug.jnew_0 ()
  (let ((this (make-instance 'AndroidDebug)))
    (AndroidDebug.jinit_0 this)
    this))

(defun AndroidDebug.jinit_0 (this)
    (setf (slot-value this 'f_startTime) (Long.jstatic_MAX_VALUE))
    (setf (slot-value this 'f_running) nil)
    (setf (slot-value this 'f_bufferSize) (JR.i32 (* (JR.i32 (* 32 1024)) 1024)))
  this)

    
(unless (fboundp 'jm_start_0) (cl-defgeneric jm_start_0 (this)))
(cl-defmethod jm_start_0 ((this AndroidDebug))
  (let ()
    (cl-block jreturn
        (jm_setStartTime_1 this (JR.currentTimeMillis))
        (Debug.jm_startMethodTracing_2 "trace" (JR.lexicalField this 'f_bufferSize))
        (jm_setRunning_1 this t))))

    
(unless (fboundp 'jm_stop_0) (cl-defgeneric jm_stop_0 (this)))
(cl-defmethod jm_stop_0 ((this AndroidDebug))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_startTime) (Long.jstatic_MAX_VALUE))
        (Debug.jm_stopMethodTracing_0)
        (jm_setRunning_1 this nil))))

    
(unless (fboundp 'jm_getMaxTime_0) (cl-defgeneric jm_getMaxTime_0 (this)))
(cl-defmethod jm_getMaxTime_0 ((this AndroidDebug))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 120000))))

    
(unless (fboundp 'jm_setStartTime_1) (cl-defgeneric jm_setStartTime_1 (this p1)))
(cl-defmethod jm_setStartTime_1 ((this AndroidDebug) l_startTime)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_startTime) l_startTime))))

    
(unless (fboundp 'jm_getStartTime_0) (cl-defgeneric jm_getStartTime_0 (this)))
(cl-defmethod jm_getStartTime_0 ((this AndroidDebug))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_startTime)))))

    
(unless (fboundp 'jm_setRunning_1) (cl-defgeneric jm_setRunning_1 (this p1)))
(cl-defmethod jm_setRunning_1 ((this AndroidDebug) l_running)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_running) l_running))))

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this AndroidDebug))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_running)))))
(JR.inheritStatics "AndroidDebug" "DebugInterface")


(JR.classPackage "AndroidDebug" "org.allbinary.debug")

