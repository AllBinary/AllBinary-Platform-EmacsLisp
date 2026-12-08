;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2009 AllBinary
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
;;;; package org.allbinary.android.input.motion

(defclass GameInputMotionEventProcessorFactory (JObject)
  ())

(defun GameInputMotionEventProcessorFactory.jnew_0 ()
  (let ((this (make-instance 'GameInputMotionEventProcessorFactory)))
    (GameInputMotionEventProcessorFactory.jinit_0 this)
    this))

(defun GameInputMotionEventProcessorFactory.jinit_0 (this)
  this)

    
(defun GameInputMotionEventProcessorFactory.jm_getInstance_0 ()
  (let (l_SDK_VERSION)
    (cl-block jreturn
        (setf l_SDK_VERSION (jm_getVersion_0 (AndroidInfoFactory.jm_getInstance_0)))
        (if (<= l_SDK_VERSION 4)
            (progn
            (cl-return-from jreturn (GameInputMotionEventProcessorAPI1.jm_getInstance_0)))
            (progn
            (cl-return-from jreturn (GameInputMotionEventProcessorAPI5.jm_getInstance_0)))))))


(JR.classPackage "GameInputMotionEventProcessorFactory" "org.allbinary.android.input.motion")

