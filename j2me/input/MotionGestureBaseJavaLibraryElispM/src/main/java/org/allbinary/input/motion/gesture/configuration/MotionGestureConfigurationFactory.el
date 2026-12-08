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
;;;; package org.allbinary.input.motion.gesture.configuration

(defclass MotionGestureConfigurationFactory (JObject)
  ())

(defvar MotionGestureConfigurationFactory.jcell_config :jnone)
(defun MotionGestureConfigurationFactory.jstatic_config ()
  (when (eq MotionGestureConfigurationFactory.jcell_config :jnone) (setq MotionGestureConfigurationFactory.jcell_config nil) (setq MotionGestureConfigurationFactory.jcell_config (MotionGestureConfiguration.jnew_0)))
  MotionGestureConfigurationFactory.jcell_config)
(defun MotionGestureConfigurationFactory.jset_config (value) (setq MotionGestureConfigurationFactory.jcell_config value))
(gv-define-simple-setter MotionGestureConfigurationFactory.jstatic_config MotionGestureConfigurationFactory.jset_config)

    
(defun MotionGestureConfigurationFactory.jnew_0 ()
  (let ((this (make-instance 'MotionGestureConfigurationFactory)))
    (MotionGestureConfigurationFactory.jinit_0 this)
    this))

(defun MotionGestureConfigurationFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun MotionGestureConfigurationFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MotionGestureConfigurationFactory.jstatic_config)))))


(JR.classPackage "MotionGestureConfigurationFactory" "org.allbinary.input.motion.gesture.configuration")

