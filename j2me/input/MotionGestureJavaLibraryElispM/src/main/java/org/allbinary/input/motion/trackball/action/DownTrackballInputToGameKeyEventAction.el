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

(defclass DownTrackballInputToGameKeyEventAction (GameKeyCompleteMotionGestureInputEvent)
  ())

(defvar DownTrackballInputToGameKeyEventAction.jcell_instance :jnone)
(defun DownTrackballInputToGameKeyEventAction.jstatic_instance ()
  (when (eq DownTrackballInputToGameKeyEventAction.jcell_instance :jnone) (setq DownTrackballInputToGameKeyEventAction.jcell_instance nil) (setq DownTrackballInputToGameKeyEventAction.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  DownTrackballInputToGameKeyEventAction.jcell_instance)
(defun DownTrackballInputToGameKeyEventAction.jset_instance (value) (setq DownTrackballInputToGameKeyEventAction.jcell_instance value))
(gv-define-simple-setter DownTrackballInputToGameKeyEventAction.jstatic_instance DownTrackballInputToGameKeyEventAction.jset_instance)

    
(defun DownTrackballInputToGameKeyEventAction.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (DownTrackballInputToGameKeyEventAction.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (DownTrackballInputToGameKeyEventAction.jstatic_instance) (DownTrackballInputToGameKeyEventAction.jnew_0))))
        (cl-return-from jreturn (DownTrackballInputToGameKeyEventAction.jstatic_instance)))))

    
(defun DownTrackballInputToGameKeyEventAction.jnew_0 ()
  (let ((this (make-instance 'DownTrackballInputToGameKeyEventAction)))
    (DownTrackballInputToGameKeyEventAction.jinit_0 this)
    this))

(defun DownTrackballInputToGameKeyEventAction.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameKeyCompleteMotionGestureInputEvent" 3 this "Down Action" (slot-value (TrackballMotionGestureFactory.jm_getInstance_0) 'f_DOWN) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)))) nil)))
  this)
(JR.inheritStatics "DownTrackballInputToGameKeyEventAction" "GameKeyCompleteMotionGestureInputEvent")


(JR.classPackage "DownTrackballInputToGameKeyEventAction" "org.allbinary.input.motion.trackball.action")

