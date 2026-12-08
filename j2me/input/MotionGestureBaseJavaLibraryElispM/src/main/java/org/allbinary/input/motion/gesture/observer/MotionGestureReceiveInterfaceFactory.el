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
;;;; package org.allbinary.input.motion.gesture.observer

(defclass MotionGestureReceiveInterfaceFactory (JObject)
  ())

(defun MotionGestureReceiveInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'MotionGestureReceiveInterfaceFactory)))
    (MotionGestureReceiveInterfaceFactory.jinit_0 this)
    this))

(defun MotionGestureReceiveInterfaceFactory.jinit_0 (this)
  this)

    
(defun MotionGestureReceiveInterfaceFactory.jm_getInstance_0 ()
  (let (l_configuration)
    (cl-block jreturn
        (setf l_configuration (MotionGestureConfigurationFactory.jm_getInstance_0))
        (if (not (jm_isExecutingActionsAllowed_0 l_configuration))
            (progn
            (cl-return-from jreturn (NullCompleteMotionGestureReceiver.jnew_0)))
            (progn
            (cl-return-from jreturn (ResolveCompleteMotionGestureListener.jnew_0)))))))


(JR.classPackage "MotionGestureReceiveInterfaceFactory" "org.allbinary.input.motion.gesture.observer")

