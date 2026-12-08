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

(defclass DownTouchInputToGameKeyEventAction (GameKeyCompleteMotionGestureInputEvent)
  ())

(defvar DownTouchInputToGameKeyEventAction.jcell_instance :jnone)
(defun DownTouchInputToGameKeyEventAction.jstatic_instance ()
  (when (eq DownTouchInputToGameKeyEventAction.jcell_instance :jnone) (setq DownTouchInputToGameKeyEventAction.jcell_instance nil) (setq DownTouchInputToGameKeyEventAction.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  DownTouchInputToGameKeyEventAction.jcell_instance)
(defun DownTouchInputToGameKeyEventAction.jset_instance (value) (setq DownTouchInputToGameKeyEventAction.jcell_instance value))
(gv-define-simple-setter DownTouchInputToGameKeyEventAction.jstatic_instance DownTouchInputToGameKeyEventAction.jset_instance)

    
(defun DownTouchInputToGameKeyEventAction.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (DownTouchInputToGameKeyEventAction.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (DownTouchInputToGameKeyEventAction.jstatic_instance) (DownTouchInputToGameKeyEventAction.jnew_0))))
        (cl-return-from jreturn (DownTouchInputToGameKeyEventAction.jstatic_instance)))))

    
(defun DownTouchInputToGameKeyEventAction.jnew_0 ()
  (let ((this (make-instance 'DownTouchInputToGameKeyEventAction)))
    (DownTouchInputToGameKeyEventAction.jinit_0 this)
    this))

(defun DownTouchInputToGameKeyEventAction.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameKeyCompleteMotionGestureInputEvent" 3 this "Down Action" (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_DOWN) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)))) nil)))
  this)
(JR.inheritStatics "DownTouchInputToGameKeyEventAction" "GameKeyCompleteMotionGestureInputEvent")


(JR.classPackage "DownTouchInputToGameKeyEventAction" "org.allbinary.input.motion.touch.action")

