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

(defclass UpOrientationInputToGameKeyEventAction (GameKeyCompleteMotionGestureInputEvent)
  ())

(defvar UpOrientationInputToGameKeyEventAction.jcell_instance :jnone)
(defun UpOrientationInputToGameKeyEventAction.jstatic_instance ()
  (when (eq UpOrientationInputToGameKeyEventAction.jcell_instance :jnone) (setq UpOrientationInputToGameKeyEventAction.jcell_instance nil) (setq UpOrientationInputToGameKeyEventAction.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  UpOrientationInputToGameKeyEventAction.jcell_instance)
(defun UpOrientationInputToGameKeyEventAction.jset_instance (value) (setq UpOrientationInputToGameKeyEventAction.jcell_instance value))
(gv-define-simple-setter UpOrientationInputToGameKeyEventAction.jstatic_instance UpOrientationInputToGameKeyEventAction.jset_instance)

    
(defun UpOrientationInputToGameKeyEventAction.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (UpOrientationInputToGameKeyEventAction.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (UpOrientationInputToGameKeyEventAction.jstatic_instance) (UpOrientationInputToGameKeyEventAction.jnew_0))))
        (cl-return-from jreturn (UpOrientationInputToGameKeyEventAction.jstatic_instance)))))

    
(defun UpOrientationInputToGameKeyEventAction.jnew_0 ()
  (let ((this (make-instance 'UpOrientationInputToGameKeyEventAction)))
    (UpOrientationInputToGameKeyEventAction.jinit_0 this)
    this))

(defun UpOrientationInputToGameKeyEventAction.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameKeyCompleteMotionGestureInputEvent" 3 this "Up Action" (slot-value (OrientationMotionGestureFactory.jm_getInstance_0) 'f_UP) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)))) nil)))
  this)
(JR.inheritStatics "UpOrientationInputToGameKeyEventAction" "GameKeyCompleteMotionGestureInputEvent")


(JR.classPackage "UpOrientationInputToGameKeyEventAction" "org.allbinary.input.motion.gyro.action")

