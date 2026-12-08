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
;;;; package org.allbinary.animation.transition.shake

(defclass NoShakeAnimationListener (ShakeAnimationListener)
  ())

(defvar NoShakeAnimationListener.jcell_NO_SHAKE_ANIMATION_LISTENER :jnone)
(defun NoShakeAnimationListener.jstatic_NO_SHAKE_ANIMATION_LISTENER ()
  (when (eq NoShakeAnimationListener.jcell_NO_SHAKE_ANIMATION_LISTENER :jnone) (setq NoShakeAnimationListener.jcell_NO_SHAKE_ANIMATION_LISTENER nil) (setq NoShakeAnimationListener.jcell_NO_SHAKE_ANIMATION_LISTENER (NoShakeAnimationListener.jnew_0)))
  NoShakeAnimationListener.jcell_NO_SHAKE_ANIMATION_LISTENER)
(defun NoShakeAnimationListener.jset_NO_SHAKE_ANIMATION_LISTENER (value) (setq NoShakeAnimationListener.jcell_NO_SHAKE_ANIMATION_LISTENER value))
(gv-define-simple-setter NoShakeAnimationListener.jstatic_NO_SHAKE_ANIMATION_LISTENER NoShakeAnimationListener.jset_NO_SHAKE_ANIMATION_LISTENER)

(defun NoShakeAnimationListener.jnew_0 ()
  (let ((this (make-instance 'NoShakeAnimationListener)))
    (NoShakeAnimationListener.jinit_0 this)
    this))

(defun NoShakeAnimationListener.jinit_0 (this)
  (JR.superInit "ShakeAnimationListener" 0 this)
  this)
(JR.inheritStatics "NoShakeAnimationListener" "ShakeAnimationListener")


(JR.classPackage "NoShakeAnimationListener" "org.allbinary.animation.transition.shake")

