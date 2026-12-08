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

(defclass RollRightOrientationInputToGameKeyEventAction (GameKeyCompleteMotionGestureInputEvent)
  ())

(defvar RollRightOrientationInputToGameKeyEventAction.jcell_instance :jnone)
(defun RollRightOrientationInputToGameKeyEventAction.jstatic_instance ()
  (when (eq RollRightOrientationInputToGameKeyEventAction.jcell_instance :jnone) (setq RollRightOrientationInputToGameKeyEventAction.jcell_instance nil) (setq RollRightOrientationInputToGameKeyEventAction.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  RollRightOrientationInputToGameKeyEventAction.jcell_instance)
(defun RollRightOrientationInputToGameKeyEventAction.jset_instance (value) (setq RollRightOrientationInputToGameKeyEventAction.jcell_instance value))
(gv-define-simple-setter RollRightOrientationInputToGameKeyEventAction.jstatic_instance RollRightOrientationInputToGameKeyEventAction.jset_instance)

    
(defun RollRightOrientationInputToGameKeyEventAction.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (RollRightOrientationInputToGameKeyEventAction.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (RollRightOrientationInputToGameKeyEventAction.jstatic_instance) (RollRightOrientationInputToGameKeyEventAction.jnew_0))))
        (cl-return-from jreturn (RollRightOrientationInputToGameKeyEventAction.jstatic_instance)))))

    
(defun RollRightOrientationInputToGameKeyEventAction.jnew_0 ()
  (let ((this (make-instance 'RollRightOrientationInputToGameKeyEventAction)))
    (RollRightOrientationInputToGameKeyEventAction.jinit_0 this)
    this))

(defun RollRightOrientationInputToGameKeyEventAction.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameKeyCompleteMotionGestureInputEvent" 3 this "Roll Right Action" (slot-value (OrientationMotionGestureFactory.jm_getInstance_0) 'f_ROLL_RIGHT) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)))) nil)))
  this)
(JR.inheritStatics "RollRightOrientationInputToGameKeyEventAction" "GameKeyCompleteMotionGestureInputEvent")


(JR.classPackage "RollRightOrientationInputToGameKeyEventAction" "org.allbinary.input.motion.gyro.action")

