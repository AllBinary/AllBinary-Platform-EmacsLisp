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
;;;; package org.allbinary.game.input.motion.action

(defclass NoCompleteMotionGestureInputEventListener (JObject)
  ())

(JR.registerInterfaces (quote NoCompleteMotionGestureInputEventListener) (quote (CompleteMotionGestureInputEventListenerInterface )))

(defvar NoCompleteMotionGestureInputEventListener.jcell_instance :jnone)
(defun NoCompleteMotionGestureInputEventListener.jstatic_instance ()
  (when (eq NoCompleteMotionGestureInputEventListener.jcell_instance :jnone) (setq NoCompleteMotionGestureInputEventListener.jcell_instance nil) (setq NoCompleteMotionGestureInputEventListener.jcell_instance (NoCompleteMotionGestureInputEventListener.jnew_0)))
  NoCompleteMotionGestureInputEventListener.jcell_instance)
(defun NoCompleteMotionGestureInputEventListener.jset_instance (value) (setq NoCompleteMotionGestureInputEventListener.jcell_instance value))
(gv-define-simple-setter NoCompleteMotionGestureInputEventListener.jstatic_instance NoCompleteMotionGestureInputEventListener.jset_instance)

    
(defun NoCompleteMotionGestureInputEventListener.jnew_0 ()
  (let ((this (make-instance 'NoCompleteMotionGestureInputEventListener)))
    (NoCompleteMotionGestureInputEventListener.jinit_0 this)
    this))

(defun NoCompleteMotionGestureInputEventListener.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this NoCompleteMotionGestureInputEventListener) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onCompleteMotionGestureInputEvent_1) (cl-defgeneric jm_onCompleteMotionGestureInputEvent_1 (this p1)))
(cl-defmethod jm_onCompleteMotionGestureInputEvent_1 ((this NoCompleteMotionGestureInputEventListener) l_completeMotionGestureInputEvent)
  (let ()
    (cl-block jreturn nil)))

    
(defun NoCompleteMotionGestureInputEventListener.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NoCompleteMotionGestureInputEventListener.jstatic_instance)))))
(JR.inheritStatics "NoCompleteMotionGestureInputEventListener" "CompleteMotionGestureInputEventListenerInterface")


(JR.classPackage "NoCompleteMotionGestureInputEventListener" "org.allbinary.game.input.motion.action")

