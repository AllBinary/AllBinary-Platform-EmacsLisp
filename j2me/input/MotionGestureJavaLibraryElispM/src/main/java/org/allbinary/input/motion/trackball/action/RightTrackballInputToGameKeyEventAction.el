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

(defclass RightTrackballInputToGameKeyEventAction (GameKeyCompleteMotionGestureInputEvent)
  ())

(defvar RightTrackballInputToGameKeyEventAction.jcell_instance :jnone)
(defun RightTrackballInputToGameKeyEventAction.jstatic_instance ()
  (when (eq RightTrackballInputToGameKeyEventAction.jcell_instance :jnone) (setq RightTrackballInputToGameKeyEventAction.jcell_instance nil) (setq RightTrackballInputToGameKeyEventAction.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  RightTrackballInputToGameKeyEventAction.jcell_instance)
(defun RightTrackballInputToGameKeyEventAction.jset_instance (value) (setq RightTrackballInputToGameKeyEventAction.jcell_instance value))
(gv-define-simple-setter RightTrackballInputToGameKeyEventAction.jstatic_instance RightTrackballInputToGameKeyEventAction.jset_instance)

    
(defun RightTrackballInputToGameKeyEventAction.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (RightTrackballInputToGameKeyEventAction.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (RightTrackballInputToGameKeyEventAction.jstatic_instance) (RightTrackballInputToGameKeyEventAction.jnew_0))))
        (cl-return-from jreturn (RightTrackballInputToGameKeyEventAction.jstatic_instance)))))

    
(defun RightTrackballInputToGameKeyEventAction.jnew_0 ()
  (let ((this (make-instance 'RightTrackballInputToGameKeyEventAction)))
    (RightTrackballInputToGameKeyEventAction.jinit_0 this)
    this))

(defun RightTrackballInputToGameKeyEventAction.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameKeyCompleteMotionGestureInputEvent" 3 this "Right Action" (slot-value (TrackballMotionGestureFactory.jm_getInstance_0) 'f_RIGHT) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)))) nil)))
  this)
(JR.inheritStatics "RightTrackballInputToGameKeyEventAction" "GameKeyCompleteMotionGestureInputEvent")


(JR.classPackage "RightTrackballInputToGameKeyEventAction" "org.allbinary.input.motion.trackball.action")

