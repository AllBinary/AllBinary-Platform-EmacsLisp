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

(defclass RightOrientationInputToGameKeyEventAction (GameKeyCompleteMotionGestureInputEvent)
  ())

(defvar RightOrientationInputToGameKeyEventAction.jcell_instance :jnone)
(defun RightOrientationInputToGameKeyEventAction.jstatic_instance ()
  (when (eq RightOrientationInputToGameKeyEventAction.jcell_instance :jnone) (setq RightOrientationInputToGameKeyEventAction.jcell_instance nil) (setq RightOrientationInputToGameKeyEventAction.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  RightOrientationInputToGameKeyEventAction.jcell_instance)
(defun RightOrientationInputToGameKeyEventAction.jset_instance (value) (setq RightOrientationInputToGameKeyEventAction.jcell_instance value))
(gv-define-simple-setter RightOrientationInputToGameKeyEventAction.jstatic_instance RightOrientationInputToGameKeyEventAction.jset_instance)

    
(defun RightOrientationInputToGameKeyEventAction.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (RightOrientationInputToGameKeyEventAction.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (RightOrientationInputToGameKeyEventAction.jstatic_instance) (RightOrientationInputToGameKeyEventAction.jnew_0))))
        (cl-return-from jreturn (RightOrientationInputToGameKeyEventAction.jstatic_instance)))))

    
(defun RightOrientationInputToGameKeyEventAction.jnew_0 ()
  (let ((this (make-instance 'RightOrientationInputToGameKeyEventAction)))
    (RightOrientationInputToGameKeyEventAction.jinit_0 this)
    this))

(defun RightOrientationInputToGameKeyEventAction.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameKeyCompleteMotionGestureInputEvent" 3 this "Right Action" (slot-value (OrientationMotionGestureFactory.jm_getInstance_0) 'f_RIGHT) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)))) nil)))
  this)
(JR.inheritStatics "RightOrientationInputToGameKeyEventAction" "GameKeyCompleteMotionGestureInputEvent")


(JR.classPackage "RightOrientationInputToGameKeyEventAction" "org.allbinary.input.motion.gyro.action")

