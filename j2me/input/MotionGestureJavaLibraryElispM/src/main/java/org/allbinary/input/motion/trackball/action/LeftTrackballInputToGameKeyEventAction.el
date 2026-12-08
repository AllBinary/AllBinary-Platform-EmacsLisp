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
;;;; package org.allbinary.input.motion.trackball.action

(defclass LeftTrackballInputToGameKeyEventAction (GameKeyCompleteMotionGestureInputEvent)
  ())

(defvar LeftTrackballInputToGameKeyEventAction.jcell_instance :jnone)
(defun LeftTrackballInputToGameKeyEventAction.jstatic_instance ()
  (when (eq LeftTrackballInputToGameKeyEventAction.jcell_instance :jnone) (setq LeftTrackballInputToGameKeyEventAction.jcell_instance nil) (setq LeftTrackballInputToGameKeyEventAction.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  LeftTrackballInputToGameKeyEventAction.jcell_instance)
(defun LeftTrackballInputToGameKeyEventAction.jset_instance (value) (setq LeftTrackballInputToGameKeyEventAction.jcell_instance value))
(gv-define-simple-setter LeftTrackballInputToGameKeyEventAction.jstatic_instance LeftTrackballInputToGameKeyEventAction.jset_instance)

    
(defun LeftTrackballInputToGameKeyEventAction.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (LeftTrackballInputToGameKeyEventAction.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (LeftTrackballInputToGameKeyEventAction.jstatic_instance) (LeftTrackballInputToGameKeyEventAction.jnew_0))))
        (cl-return-from jreturn (LeftTrackballInputToGameKeyEventAction.jstatic_instance)))))

    
(defun LeftTrackballInputToGameKeyEventAction.jnew_0 ()
  (let ((this (make-instance 'LeftTrackballInputToGameKeyEventAction)))
    (LeftTrackballInputToGameKeyEventAction.jinit_0 this)
    this))

(defun LeftTrackballInputToGameKeyEventAction.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameKeyCompleteMotionGestureInputEvent" 3 this "Left Action" (slot-value (TrackballMotionGestureFactory.jm_getInstance_0) 'f_LEFT) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)))) nil)))
  this)
(JR.inheritStatics "LeftTrackballInputToGameKeyEventAction" "GameKeyCompleteMotionGestureInputEvent")


(JR.classPackage "LeftTrackballInputToGameKeyEventAction" "org.allbinary.input.motion.trackball.action")

