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

(defclass GameInputMotionInfoFactory (JObject)
  ())

(defun GameInputMotionInfoFactory.jnew_0 ()
  (let ((this (make-instance 'GameInputMotionInfoFactory)))
    (GameInputMotionInfoFactory.jinit_0 this)
    this))

(defun GameInputMotionInfoFactory.jinit_0 (this)
  this)

    
(defun GameInputMotionInfoFactory.jm_getInstance_0 ()
  (let (l_SDK_VERSION)
    (cl-block jreturn
        (setf l_SDK_VERSION (jm_getVersion_0 (AndroidInfoFactory.jm_getInstance_0)))
        (if (<= l_SDK_VERSION 4)
            (progn
            (cl-return-from jreturn (GameInputMotionInfoAPI1.jm_getInstance_0)))
            (progn
            (cl-return-from jreturn (GameInputMotionInfoAPI5.jm_getInstance_0)))))))


(JR.classPackage "GameInputMotionInfoFactory" "org.allbinary.android.input.motion")

