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

(defclass LeftOrientationInputToGameKeyEventAction (GameKeyCompleteMotionGestureInputEvent)
  ())

(defvar LeftOrientationInputToGameKeyEventAction.jcell_instance :jnone)
(defun LeftOrientationInputToGameKeyEventAction.jstatic_instance ()
  (when (eq LeftOrientationInputToGameKeyEventAction.jcell_instance :jnone) (setq LeftOrientationInputToGameKeyEventAction.jcell_instance nil) (setq LeftOrientationInputToGameKeyEventAction.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  LeftOrientationInputToGameKeyEventAction.jcell_instance)
(defun LeftOrientationInputToGameKeyEventAction.jset_instance (value) (setq LeftOrientationInputToGameKeyEventAction.jcell_instance value))
(gv-define-simple-setter LeftOrientationInputToGameKeyEventAction.jstatic_instance LeftOrientationInputToGameKeyEventAction.jset_instance)

    
(defun LeftOrientationInputToGameKeyEventAction.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (LeftOrientationInputToGameKeyEventAction.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (LeftOrientationInputToGameKeyEventAction.jstatic_instance) (LeftOrientationInputToGameKeyEventAction.jnew_0))))
        (cl-return-from jreturn (LeftOrientationInputToGameKeyEventAction.jstatic_instance)))))

    
(defun LeftOrientationInputToGameKeyEventAction.jnew_0 ()
  (let ((this (make-instance 'LeftOrientationInputToGameKeyEventAction)))
    (LeftOrientationInputToGameKeyEventAction.jinit_0 this)
    this))

(defun LeftOrientationInputToGameKeyEventAction.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameKeyCompleteMotionGestureInputEvent" 3 this "Left Action" (slot-value (OrientationMotionGestureFactory.jm_getInstance_0) 'f_LEFT) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)))) nil)))
  this)
(JR.inheritStatics "LeftOrientationInputToGameKeyEventAction" "GameKeyCompleteMotionGestureInputEvent")


(JR.classPackage "LeftOrientationInputToGameKeyEventAction" "org.allbinary.input.motion.gyro.action")

