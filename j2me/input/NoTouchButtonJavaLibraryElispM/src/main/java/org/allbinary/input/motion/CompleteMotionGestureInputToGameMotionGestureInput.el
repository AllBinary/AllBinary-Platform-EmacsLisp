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
;;;; package org.allbinary.input.motion

(defclass CompleteMotionGestureInputToGameMotionGestureInput (JObject)
  ((f_commonStrings :initform nil)))

(defvar CompleteMotionGestureInputToGameMotionGestureInput.jcell_instance :jnone)
(defun CompleteMotionGestureInputToGameMotionGestureInput.jstatic_instance ()
  (when (eq CompleteMotionGestureInputToGameMotionGestureInput.jcell_instance :jnone) (setq CompleteMotionGestureInputToGameMotionGestureInput.jcell_instance nil) (setq CompleteMotionGestureInputToGameMotionGestureInput.jcell_instance (CompleteMotionGestureInputToGameMotionGestureInput.jnew_0)))
  CompleteMotionGestureInputToGameMotionGestureInput.jcell_instance)
(defun CompleteMotionGestureInputToGameMotionGestureInput.jset_instance (value) (setq CompleteMotionGestureInputToGameMotionGestureInput.jcell_instance value))
(gv-define-simple-setter CompleteMotionGestureInputToGameMotionGestureInput.jstatic_instance CompleteMotionGestureInputToGameMotionGestureInput.jset_instance)

(defun CompleteMotionGestureInputToGameMotionGestureInput.jnew_0 ()
  (let ((this (make-instance 'CompleteMotionGestureInputToGameMotionGestureInput)))
    (CompleteMotionGestureInputToGameMotionGestureInput.jinit_0 this)
    this))

(defun CompleteMotionGestureInputToGameMotionGestureInput.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)

    
(defun CompleteMotionGestureInputToGameMotionGestureInput.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CompleteMotionGestureInputToGameMotionGestureInput.jstatic_instance)))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this CompleteMotionGestureInputToGameMotionGestureInput))
  (let ()
    (cl-block jreturn
        (PreLogUtil.jm_put_3 "No Touch Button = No Compound Motion Gestures" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT)))))


(JR.classPackage "CompleteMotionGestureInputToGameMotionGestureInput" "org.allbinary.input.motion")

