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
;;;; package org.allbinary.android.input.motion.api5

(defclass GameInputMotionInfoAPI5 (GameInputMotionInfo)
  ())

(defvar GameInputMotionInfoAPI5.jcell_instance :jnone)
(defun GameInputMotionInfoAPI5.jstatic_instance ()
  (when (eq GameInputMotionInfoAPI5.jcell_instance :jnone) (setq GameInputMotionInfoAPI5.jcell_instance nil) (setq GameInputMotionInfoAPI5.jcell_instance (GameInputMotionInfoAPI5.jnew_0)))
  GameInputMotionInfoAPI5.jcell_instance)
(defun GameInputMotionInfoAPI5.jset_instance (value) (setq GameInputMotionInfoAPI5.jcell_instance value))
(gv-define-simple-setter GameInputMotionInfoAPI5.jstatic_instance GameInputMotionInfoAPI5.jset_instance)

    
(defun GameInputMotionInfoAPI5.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameInputMotionInfoAPI5.jstatic_instance)))))

    
(defun GameInputMotionInfoAPI5.jnew_0 ()
  (let ((this (make-instance 'GameInputMotionInfoAPI5)))
    (GameInputMotionInfoAPI5.jinit_0 this)
    this))

(defun GameInputMotionInfoAPI5.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameInputMotionInfo" 2 this (Integer.jstatic_MAX_VALUE) 10) nil)))
  this)
(JR.inheritStatics "GameInputMotionInfoAPI5" "GameInputMotionInfo")


(JR.classPackage "GameInputMotionInfoAPI5" "org.allbinary.android.input.motion.api5")

