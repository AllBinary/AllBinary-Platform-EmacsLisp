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

(defclass UpTrackballInputToGameKeyEventAction (GameKeyCompleteMotionGestureInputEvent)
  ())

(defvar UpTrackballInputToGameKeyEventAction.jcell_instance :jnone)
(defun UpTrackballInputToGameKeyEventAction.jstatic_instance ()
  (when (eq UpTrackballInputToGameKeyEventAction.jcell_instance :jnone) (setq UpTrackballInputToGameKeyEventAction.jcell_instance nil) (setq UpTrackballInputToGameKeyEventAction.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  UpTrackballInputToGameKeyEventAction.jcell_instance)
(defun UpTrackballInputToGameKeyEventAction.jset_instance (value) (setq UpTrackballInputToGameKeyEventAction.jcell_instance value))
(gv-define-simple-setter UpTrackballInputToGameKeyEventAction.jstatic_instance UpTrackballInputToGameKeyEventAction.jset_instance)

    
(defun UpTrackballInputToGameKeyEventAction.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (UpTrackballInputToGameKeyEventAction.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (UpTrackballInputToGameKeyEventAction.jstatic_instance) (UpTrackballInputToGameKeyEventAction.jnew_0))))
        (cl-return-from jreturn (UpTrackballInputToGameKeyEventAction.jstatic_instance)))))

    
(defun UpTrackballInputToGameKeyEventAction.jnew_0 ()
  (let ((this (make-instance 'UpTrackballInputToGameKeyEventAction)))
    (UpTrackballInputToGameKeyEventAction.jinit_0 this)
    this))

(defun UpTrackballInputToGameKeyEventAction.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameKeyCompleteMotionGestureInputEvent" 3 this "Up Action" (slot-value (TrackballMotionGestureFactory.jm_getInstance_0) 'f_UP) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)))) nil)))
  this)
(JR.inheritStatics "UpTrackballInputToGameKeyEventAction" "GameKeyCompleteMotionGestureInputEvent")


(JR.classPackage "UpTrackballInputToGameKeyEventAction" "org.allbinary.input.motion.trackball.action")

