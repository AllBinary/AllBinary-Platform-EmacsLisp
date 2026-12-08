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
;;;; package org.allbinary.input.motion.touch.action

(defclass DiagonalUpLeftTouchInputToGameKeyEventAction (GameKeyCompleteMotionGestureInputEvent)
  ())

(defvar DiagonalUpLeftTouchInputToGameKeyEventAction.jcell_instance :jnone)
(defun DiagonalUpLeftTouchInputToGameKeyEventAction.jstatic_instance ()
  (when (eq DiagonalUpLeftTouchInputToGameKeyEventAction.jcell_instance :jnone) (setq DiagonalUpLeftTouchInputToGameKeyEventAction.jcell_instance nil) (setq DiagonalUpLeftTouchInputToGameKeyEventAction.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  DiagonalUpLeftTouchInputToGameKeyEventAction.jcell_instance)
(defun DiagonalUpLeftTouchInputToGameKeyEventAction.jset_instance (value) (setq DiagonalUpLeftTouchInputToGameKeyEventAction.jcell_instance value))
(gv-define-simple-setter DiagonalUpLeftTouchInputToGameKeyEventAction.jstatic_instance DiagonalUpLeftTouchInputToGameKeyEventAction.jset_instance)

    
(defun DiagonalUpLeftTouchInputToGameKeyEventAction.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (DiagonalUpLeftTouchInputToGameKeyEventAction.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (DiagonalUpLeftTouchInputToGameKeyEventAction.jstatic_instance) (DiagonalUpLeftTouchInputToGameKeyEventAction.jnew_0))))
        (cl-return-from jreturn (DiagonalUpLeftTouchInputToGameKeyEventAction.jstatic_instance)))))

    
(defun DiagonalUpLeftTouchInputToGameKeyEventAction.jnew_0 ()
  (let ((this (make-instance 'DiagonalUpLeftTouchInputToGameKeyEventAction)))
    (DiagonalUpLeftTouchInputToGameKeyEventAction.jinit_0 this)
    this))

(defun DiagonalUpLeftTouchInputToGameKeyEventAction.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameKeyCompleteMotionGestureInputEvent" 3 this "Diagonal Up Left Action" (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_DIAGONAL_UP_LEFT) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)))) nil)))
  this)
(JR.inheritStatics "DiagonalUpLeftTouchInputToGameKeyEventAction" "GameKeyCompleteMotionGestureInputEvent")


(JR.classPackage "DiagonalUpLeftTouchInputToGameKeyEventAction" "org.allbinary.input.motion.touch.action")

