;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2009 AllBinary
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
;;;; package org.allbinary.android.input.motion

(defclass MotionEventProcessor (JObject)
  ())

    
(defun MotionEventProcessor.jnew_0 ()
  (let ((this (make-instance 'MotionEventProcessor)))
    (MotionEventProcessor.jinit_0 this)
    this))

(defun MotionEventProcessor.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this MotionEventProcessor) l_motionEvent)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "MotionEventProcessor" "org.allbinary.android.input.motion")

