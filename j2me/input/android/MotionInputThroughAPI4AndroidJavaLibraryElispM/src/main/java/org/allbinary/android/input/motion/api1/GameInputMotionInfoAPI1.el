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
;;;; package org.allbinary.android.input.motion.api1

(defclass GameInputMotionInfoAPI1 (GameInputMotionInfo)
  ())

(defvar GameInputMotionInfoAPI1.jcell_instance :jnone)
(defun GameInputMotionInfoAPI1.jstatic_instance ()
  (when (eq GameInputMotionInfoAPI1.jcell_instance :jnone) (setq GameInputMotionInfoAPI1.jcell_instance nil) (setq GameInputMotionInfoAPI1.jcell_instance (GameInputMotionInfoAPI1.jnew_0)))
  GameInputMotionInfoAPI1.jcell_instance)
(defun GameInputMotionInfoAPI1.jset_instance (value) (setq GameInputMotionInfoAPI1.jcell_instance value))
(gv-define-simple-setter GameInputMotionInfoAPI1.jstatic_instance GameInputMotionInfoAPI1.jset_instance)

    
(defun GameInputMotionInfoAPI1.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameInputMotionInfoAPI1.jstatic_instance)))))

    
(defun GameInputMotionInfoAPI1.jnew_0 ()
  (let ((this (make-instance 'GameInputMotionInfoAPI1)))
    (GameInputMotionInfoAPI1.jinit_0 this)
    this))

(defun GameInputMotionInfoAPI1.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameInputMotionInfo" 2 this 4 1) nil)))
  this)
(JR.inheritStatics "GameInputMotionInfoAPI1" "GameInputMotionInfo")


(JR.classPackage "GameInputMotionInfoAPI1" "org.allbinary.android.input.motion.api1")

