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

(defclass DownOrientationInputToGameKeyEventAction (GameKeyCompleteMotionGestureInputEvent)
  ())

(defvar DownOrientationInputToGameKeyEventAction.jcell_instance :jnone)
(defun DownOrientationInputToGameKeyEventAction.jstatic_instance ()
  (when (eq DownOrientationInputToGameKeyEventAction.jcell_instance :jnone) (setq DownOrientationInputToGameKeyEventAction.jcell_instance nil) (setq DownOrientationInputToGameKeyEventAction.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  DownOrientationInputToGameKeyEventAction.jcell_instance)
(defun DownOrientationInputToGameKeyEventAction.jset_instance (value) (setq DownOrientationInputToGameKeyEventAction.jcell_instance value))
(gv-define-simple-setter DownOrientationInputToGameKeyEventAction.jstatic_instance DownOrientationInputToGameKeyEventAction.jset_instance)

    
(defun DownOrientationInputToGameKeyEventAction.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (DownOrientationInputToGameKeyEventAction.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (DownOrientationInputToGameKeyEventAction.jstatic_instance) (DownOrientationInputToGameKeyEventAction.jnew_0))))
        (cl-return-from jreturn (DownOrientationInputToGameKeyEventAction.jstatic_instance)))))

    
(defun DownOrientationInputToGameKeyEventAction.jnew_0 ()
  (let ((this (make-instance 'DownOrientationInputToGameKeyEventAction)))
    (DownOrientationInputToGameKeyEventAction.jinit_0 this)
    this))

(defun DownOrientationInputToGameKeyEventAction.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameKeyCompleteMotionGestureInputEvent" 3 this "Down Action" (slot-value (OrientationMotionGestureFactory.jm_getInstance_0) 'f_DOWN) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)))) nil)))
  this)
(JR.inheritStatics "DownOrientationInputToGameKeyEventAction" "GameKeyCompleteMotionGestureInputEvent")


(JR.classPackage "DownOrientationInputToGameKeyEventAction" "org.allbinary.input.motion.gyro.action")

