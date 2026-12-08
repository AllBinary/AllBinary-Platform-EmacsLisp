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

(defclass DiagonalUpRightTouchInputToGameKeyEventAction (GameKeyCompleteMotionGestureInputEvent)
  ())

(defvar DiagonalUpRightTouchInputToGameKeyEventAction.jcell_instance :jnone)
(defun DiagonalUpRightTouchInputToGameKeyEventAction.jstatic_instance ()
  (when (eq DiagonalUpRightTouchInputToGameKeyEventAction.jcell_instance :jnone) (setq DiagonalUpRightTouchInputToGameKeyEventAction.jcell_instance nil) (setq DiagonalUpRightTouchInputToGameKeyEventAction.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  DiagonalUpRightTouchInputToGameKeyEventAction.jcell_instance)
(defun DiagonalUpRightTouchInputToGameKeyEventAction.jset_instance (value) (setq DiagonalUpRightTouchInputToGameKeyEventAction.jcell_instance value))
(gv-define-simple-setter DiagonalUpRightTouchInputToGameKeyEventAction.jstatic_instance DiagonalUpRightTouchInputToGameKeyEventAction.jset_instance)

    
(defun DiagonalUpRightTouchInputToGameKeyEventAction.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (DiagonalUpRightTouchInputToGameKeyEventAction.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (DiagonalUpRightTouchInputToGameKeyEventAction.jstatic_instance) (DiagonalUpRightTouchInputToGameKeyEventAction.jnew_0))))
        (cl-return-from jreturn (DiagonalUpRightTouchInputToGameKeyEventAction.jstatic_instance)))))

    
(defun DiagonalUpRightTouchInputToGameKeyEventAction.jnew_0 ()
  (let ((this (make-instance 'DiagonalUpRightTouchInputToGameKeyEventAction)))
    (DiagonalUpRightTouchInputToGameKeyEventAction.jinit_0 this)
    this))

(defun DiagonalUpRightTouchInputToGameKeyEventAction.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameKeyCompleteMotionGestureInputEvent" 3 this "Diagonal Up Right Action" (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_DIAGONAL_UP_RIGHT) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)))) nil)))
  this)
(JR.inheritStatics "DiagonalUpRightTouchInputToGameKeyEventAction" "GameKeyCompleteMotionGestureInputEvent")


(JR.classPackage "DiagonalUpRightTouchInputToGameKeyEventAction" "org.allbinary.input.motion.touch.action")

