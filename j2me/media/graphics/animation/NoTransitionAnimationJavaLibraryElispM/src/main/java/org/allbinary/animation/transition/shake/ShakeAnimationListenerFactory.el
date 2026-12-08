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

(defclass ShakeAnimationListenerFactory (JObject)
  ())

(defun ShakeAnimationListenerFactory.jnew_0 ()
  (let ((this (make-instance 'ShakeAnimationListenerFactory)))
    (ShakeAnimationListenerFactory.jinit_0 this)
    this))

(defun ShakeAnimationListenerFactory.jinit_0 (this)
  this)

    
(defun ShakeAnimationListenerFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NoShakeAnimationListener.jnew_0)))))


(JR.classPackage "ShakeAnimationListenerFactory" "org.allbinary.animation.transition.shake")

