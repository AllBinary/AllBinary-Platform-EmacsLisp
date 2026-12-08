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

(defclass BaseGameInputMotionEventProcessor (MotionEventProcessor)
  ((f_commonStrings :initform nil)
   (f_gameMotionGestureListener :initform nil)))

    
(defun BaseGameInputMotionEventProcessor.jnew_0 ()
  (let ((this (make-instance 'BaseGameInputMotionEventProcessor)))
    (BaseGameInputMotionEventProcessor.jinit_0 this)
    this))

(defun BaseGameInputMotionEventProcessor.jinit_0 (this)
  (JR.superInit "MotionEventProcessor" 0 this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameMotionGestureListener) (GameMotionGestureListener.jnew_1 (MotionGestureReceiveInterfaceFactory.jm_getInstance_0)))
        (jm_addListener_0 this)))
  this)

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this BaseGameInputMotionEventProcessor) l_motionEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_addListener_0) (cl-defgeneric jm_addListener_0 (this)))
(cl-defmethod jm_addListener_0 ((this BaseGameInputMotionEventProcessor))
  (let (l_motionGesturesHandler)
    (cl-block jreturn
        (setf l_motionGesturesHandler (BasicMotionGesturesHandler.jm_getInstance_0))
        (jm_addListenerInterface_1 l_motionGesturesHandler (JR.lexicalField this 'f_gameMotionGestureListener)))))
(JR.inheritStatics "BaseGameInputMotionEventProcessor" "MotionEventProcessor")


(JR.classPackage "BaseGameInputMotionEventProcessor" "org.allbinary.android.input.motion")

