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
;;;; package org.allbinary.game.displayable.canvas

(defclass GameRunnable (JObject)
  ((f_WAIT :initform 0)
   (f_FAST :initform 0)
   (f_waitInMillis :initform 0)))

(JR.registerInterfaces (quote GameRunnable) (quote (Runnable )))

    
(defun GameRunnable.jnew_0 ()
  (let ((this (make-instance 'GameRunnable)))
    (GameRunnable.jinit_0 this)
    this))

(defun GameRunnable.jinit_0 (this)
    (setf (slot-value this 'f_WAIT) 240)
    (setf (slot-value this 'f_FAST) 60)
    (setf (slot-value this 'f_waitInMillis) (JR.i64 (JR.lexicalField this 'f_WAIT)))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this GameRunnable))
  (let ()
    (cl-block jreturn
        (jm_process_0 (DisplayInfoSingleton.jm_getInstance_0)))))

    
(unless (fboundp 'jm_processLoopSleep_0) (cl-defgeneric jm_processLoopSleep_0 (this)))
(cl-defmethod jm_processLoopSleep_0 ((this GameRunnable))
  (let ()
    (cl-block jreturn
        (Thread.jm_sleep_1 (JR.lexicalField this 'f_waitInMillis)))))
(JR.inheritStatics "GameRunnable" "Runnable")


(JR.classPackage "GameRunnable" "org.allbinary.game.displayable.canvas")

