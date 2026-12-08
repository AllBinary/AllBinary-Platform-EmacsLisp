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

(defclass DiagonalDownLeftTouchInputToGameKeyEventAction (GameKeyCompleteMotionGestureInputEvent)
  ())

(defvar DiagonalDownLeftTouchInputToGameKeyEventAction.jcell_instance :jnone)
(defun DiagonalDownLeftTouchInputToGameKeyEventAction.jstatic_instance ()
  (when (eq DiagonalDownLeftTouchInputToGameKeyEventAction.jcell_instance :jnone) (setq DiagonalDownLeftTouchInputToGameKeyEventAction.jcell_instance nil) (setq DiagonalDownLeftTouchInputToGameKeyEventAction.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  DiagonalDownLeftTouchInputToGameKeyEventAction.jcell_instance)
(defun DiagonalDownLeftTouchInputToGameKeyEventAction.jset_instance (value) (setq DiagonalDownLeftTouchInputToGameKeyEventAction.jcell_instance value))
(gv-define-simple-setter DiagonalDownLeftTouchInputToGameKeyEventAction.jstatic_instance DiagonalDownLeftTouchInputToGameKeyEventAction.jset_instance)

    
(defun DiagonalDownLeftTouchInputToGameKeyEventAction.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (DiagonalDownLeftTouchInputToGameKeyEventAction.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (DiagonalDownLeftTouchInputToGameKeyEventAction.jstatic_instance) (DiagonalDownLeftTouchInputToGameKeyEventAction.jnew_0))))
        (cl-return-from jreturn (DiagonalDownLeftTouchInputToGameKeyEventAction.jstatic_instance)))))

    
(defun DiagonalDownLeftTouchInputToGameKeyEventAction.jnew_0 ()
  (let ((this (make-instance 'DiagonalDownLeftTouchInputToGameKeyEventAction)))
    (DiagonalDownLeftTouchInputToGameKeyEventAction.jinit_0 this)
    this))

(defun DiagonalDownLeftTouchInputToGameKeyEventAction.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameKeyCompleteMotionGestureInputEvent" 3 this "Diagonal Down Left Action" (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_DIAGONAL_DOWN_LEFT) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)))) nil)))
  this)
(JR.inheritStatics "DiagonalDownLeftTouchInputToGameKeyEventAction" "GameKeyCompleteMotionGestureInputEvent")


(JR.classPackage "DiagonalDownLeftTouchInputToGameKeyEventAction" "org.allbinary.input.motion.touch.action")

