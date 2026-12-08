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

(defclass RightTouchInputToGameKeyEventAction (GameKeyCompleteMotionGestureInputEvent)
  ())

(defvar RightTouchInputToGameKeyEventAction.jcell_instance :jnone)
(defun RightTouchInputToGameKeyEventAction.jstatic_instance ()
  (when (eq RightTouchInputToGameKeyEventAction.jcell_instance :jnone) (setq RightTouchInputToGameKeyEventAction.jcell_instance nil) (setq RightTouchInputToGameKeyEventAction.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  RightTouchInputToGameKeyEventAction.jcell_instance)
(defun RightTouchInputToGameKeyEventAction.jset_instance (value) (setq RightTouchInputToGameKeyEventAction.jcell_instance value))
(gv-define-simple-setter RightTouchInputToGameKeyEventAction.jstatic_instance RightTouchInputToGameKeyEventAction.jset_instance)

    
(defun RightTouchInputToGameKeyEventAction.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (RightTouchInputToGameKeyEventAction.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (RightTouchInputToGameKeyEventAction.jstatic_instance) (RightTouchInputToGameKeyEventAction.jnew_0))))
        (cl-return-from jreturn (RightTouchInputToGameKeyEventAction.jstatic_instance)))))

    
(defun RightTouchInputToGameKeyEventAction.jnew_0 ()
  (let ((this (make-instance 'RightTouchInputToGameKeyEventAction)))
    (RightTouchInputToGameKeyEventAction.jinit_0 this)
    this))

(defun RightTouchInputToGameKeyEventAction.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameKeyCompleteMotionGestureInputEvent" 3 this "Right Action" (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_RIGHT) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)))) nil)))
  this)
(JR.inheritStatics "RightTouchInputToGameKeyEventAction" "GameKeyCompleteMotionGestureInputEvent")


(JR.classPackage "RightTouchInputToGameKeyEventAction" "org.allbinary.input.motion.touch.action")

