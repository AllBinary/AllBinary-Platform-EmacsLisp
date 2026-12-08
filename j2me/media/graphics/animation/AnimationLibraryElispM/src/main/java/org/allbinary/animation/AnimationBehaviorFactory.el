;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.animation

(defclass AnimationBehaviorFactory (JObject)
  ())

(defvar AnimationBehaviorFactory.jcell_instance :jnone)
(defun AnimationBehaviorFactory.jstatic_instance ()
  (when (eq AnimationBehaviorFactory.jcell_instance :jnone) (setq AnimationBehaviorFactory.jcell_instance nil) (setq AnimationBehaviorFactory.jcell_instance (AnimationBehaviorFactory.jnew_0)))
  AnimationBehaviorFactory.jcell_instance)
(defun AnimationBehaviorFactory.jset_instance (value) (setq AnimationBehaviorFactory.jcell_instance value))
(gv-define-simple-setter AnimationBehaviorFactory.jstatic_instance AnimationBehaviorFactory.jset_instance)

(defun AnimationBehaviorFactory.jnew_0 ()
  (let ((this (make-instance 'AnimationBehaviorFactory)))
    (AnimationBehaviorFactory.jinit_0 this)
    this))

(defun AnimationBehaviorFactory.jinit_0 (this)
  this)

    
(defun AnimationBehaviorFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AnimationBehaviorFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getOrCreateInstance_0) (cl-defgeneric jm_getOrCreateInstance_0 (this)))
(cl-defmethod jm_getOrCreateInstance_0 ((this AnimationBehaviorFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AnimationBehavior.jm_getInstance_0)))))


(JR.classPackage "AnimationBehaviorFactory" "org.allbinary.animation")

