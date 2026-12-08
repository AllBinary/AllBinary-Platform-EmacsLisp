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
;;;; package org.allbinary.input.motion.gesture

(defclass MotionGestureInput (Input)
  ())

    
(defun MotionGestureInput.jnew_2 (l_id l_name)
  (let ((this (make-instance 'MotionGestureInput)))
    (MotionGestureInput.jinit_2 this l_id l_name)
    this))

(defun MotionGestureInput.jinit_2 (this l_id l_name)
  (let (l_inputFactory)
    (cl-block jreturn
        (progn (JR.superInit "Input" 2 this l_id l_name) nil)
        (setf l_inputFactory (InputFactory.jm_getInstance_0))
        (jm_add_2 l_inputFactory (jm_getId_0 this) this)))
  this)
(JR.inheritStatics "MotionGestureInput" "Input")


(JR.classPackage "MotionGestureInput" "org.allbinary.input.motion.gesture")

