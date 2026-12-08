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
;;;; package org.allbinary.input.motion.gyro.action

(defclass RollLeftOrientationInputToGameKeyEventAction (GameKeyCompleteMotionGestureInputEvent)
  ())

(defvar RollLeftOrientationInputToGameKeyEventAction.jcell_instance :jnone)
(defun RollLeftOrientationInputToGameKeyEventAction.jstatic_instance ()
  (when (eq RollLeftOrientationInputToGameKeyEventAction.jcell_instance :jnone) (setq RollLeftOrientationInputToGameKeyEventAction.jcell_instance nil) (setq RollLeftOrientationInputToGameKeyEventAction.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  RollLeftOrientationInputToGameKeyEventAction.jcell_instance)
(defun RollLeftOrientationInputToGameKeyEventAction.jset_instance (value) (setq RollLeftOrientationInputToGameKeyEventAction.jcell_instance value))
(gv-define-simple-setter RollLeftOrientationInputToGameKeyEventAction.jstatic_instance RollLeftOrientationInputToGameKeyEventAction.jset_instance)

    
(defun RollLeftOrientationInputToGameKeyEventAction.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (RollLeftOrientationInputToGameKeyEventAction.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (RollLeftOrientationInputToGameKeyEventAction.jstatic_instance) (RollLeftOrientationInputToGameKeyEventAction.jnew_0))))
        (cl-return-from jreturn (RollLeftOrientationInputToGameKeyEventAction.jstatic_instance)))))

    
(defun RollLeftOrientationInputToGameKeyEventAction.jnew_0 ()
  (let ((this (make-instance 'RollLeftOrientationInputToGameKeyEventAction)))
    (RollLeftOrientationInputToGameKeyEventAction.jinit_0 this)
    this))

(defun RollLeftOrientationInputToGameKeyEventAction.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameKeyCompleteMotionGestureInputEvent" 3 this "Roll Left Action" (slot-value (OrientationMotionGestureFactory.jm_getInstance_0) 'f_ROLL_LEFT) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)))) nil)))
  this)
(JR.inheritStatics "RollLeftOrientationInputToGameKeyEventAction" "GameKeyCompleteMotionGestureInputEvent")


(JR.classPackage "RollLeftOrientationInputToGameKeyEventAction" "org.allbinary.input.motion.gyro.action")

