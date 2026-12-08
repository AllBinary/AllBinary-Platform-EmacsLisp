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
;;;; package org.allbinary.input.motion.touch.action

(defclass UpTouchInputToGameKeyEventAction (GameKeyCompleteMotionGestureInputEvent)
  ())

(defvar UpTouchInputToGameKeyEventAction.jcell_instance :jnone)
(defun UpTouchInputToGameKeyEventAction.jstatic_instance ()
  (when (eq UpTouchInputToGameKeyEventAction.jcell_instance :jnone) (setq UpTouchInputToGameKeyEventAction.jcell_instance nil) (setq UpTouchInputToGameKeyEventAction.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  UpTouchInputToGameKeyEventAction.jcell_instance)
(defun UpTouchInputToGameKeyEventAction.jset_instance (value) (setq UpTouchInputToGameKeyEventAction.jcell_instance value))
(gv-define-simple-setter UpTouchInputToGameKeyEventAction.jstatic_instance UpTouchInputToGameKeyEventAction.jset_instance)

    
(defun UpTouchInputToGameKeyEventAction.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (UpTouchInputToGameKeyEventAction.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (UpTouchInputToGameKeyEventAction.jstatic_instance) (UpTouchInputToGameKeyEventAction.jnew_0))))
        (cl-return-from jreturn (UpTouchInputToGameKeyEventAction.jstatic_instance)))))

    
(defun UpTouchInputToGameKeyEventAction.jnew_0 ()
  (let ((this (make-instance 'UpTouchInputToGameKeyEventAction)))
    (UpTouchInputToGameKeyEventAction.jinit_0 this)
    this))

(defun UpTouchInputToGameKeyEventAction.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameKeyCompleteMotionGestureInputEvent" 3 this "Up Action" (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_UP) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)))) nil)))
  this)
(JR.inheritStatics "UpTouchInputToGameKeyEventAction" "GameKeyCompleteMotionGestureInputEvent")


(JR.classPackage "UpTouchInputToGameKeyEventAction" "org.allbinary.input.motion.touch.action")

