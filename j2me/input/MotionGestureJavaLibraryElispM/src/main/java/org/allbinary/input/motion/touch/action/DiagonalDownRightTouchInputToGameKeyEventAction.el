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

(defclass DiagonalDownRightTouchInputToGameKeyEventAction (GameKeyCompleteMotionGestureInputEvent)
  ())

(defvar DiagonalDownRightTouchInputToGameKeyEventAction.jcell_instance :jnone)
(defun DiagonalDownRightTouchInputToGameKeyEventAction.jstatic_instance ()
  (when (eq DiagonalDownRightTouchInputToGameKeyEventAction.jcell_instance :jnone) (setq DiagonalDownRightTouchInputToGameKeyEventAction.jcell_instance nil) (setq DiagonalDownRightTouchInputToGameKeyEventAction.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  DiagonalDownRightTouchInputToGameKeyEventAction.jcell_instance)
(defun DiagonalDownRightTouchInputToGameKeyEventAction.jset_instance (value) (setq DiagonalDownRightTouchInputToGameKeyEventAction.jcell_instance value))
(gv-define-simple-setter DiagonalDownRightTouchInputToGameKeyEventAction.jstatic_instance DiagonalDownRightTouchInputToGameKeyEventAction.jset_instance)

    
(defun DiagonalDownRightTouchInputToGameKeyEventAction.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (DiagonalDownRightTouchInputToGameKeyEventAction.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (DiagonalDownRightTouchInputToGameKeyEventAction.jstatic_instance) (DiagonalDownRightTouchInputToGameKeyEventAction.jnew_0))))
        (cl-return-from jreturn (DiagonalDownRightTouchInputToGameKeyEventAction.jstatic_instance)))))

    
(defun DiagonalDownRightTouchInputToGameKeyEventAction.jnew_0 ()
  (let ((this (make-instance 'DiagonalDownRightTouchInputToGameKeyEventAction)))
    (DiagonalDownRightTouchInputToGameKeyEventAction.jinit_0 this)
    this))

(defun DiagonalDownRightTouchInputToGameKeyEventAction.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameKeyCompleteMotionGestureInputEvent" 3 this "Diagonal Down Right Action" (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_DIAGONAL_DOWN_RIGHT) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)))) nil)))
  this)
(JR.inheritStatics "DiagonalDownRightTouchInputToGameKeyEventAction" "GameKeyCompleteMotionGestureInputEvent")


(JR.classPackage "DiagonalDownRightTouchInputToGameKeyEventAction" "org.allbinary.input.motion.touch.action")

