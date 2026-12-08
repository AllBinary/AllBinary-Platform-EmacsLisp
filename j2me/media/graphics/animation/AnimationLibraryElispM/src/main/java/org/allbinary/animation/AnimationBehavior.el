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

(defclass AnimationBehavior (JObject)
  ())

(defvar AnimationBehavior.jcell_instance :jnone)
(defun AnimationBehavior.jstatic_instance ()
  (when (eq AnimationBehavior.jcell_instance :jnone) (setq AnimationBehavior.jcell_instance nil) (setq AnimationBehavior.jcell_instance (AnimationBehavior.jnew_0)))
  AnimationBehavior.jcell_instance)
(defun AnimationBehavior.jset_instance (value) (setq AnimationBehavior.jcell_instance value))
(gv-define-simple-setter AnimationBehavior.jstatic_instance AnimationBehavior.jset_instance)

(defun AnimationBehavior.jnew_0 ()
  (let ((this (make-instance 'AnimationBehavior)))
    (AnimationBehavior.jinit_0 this)
    this))

(defun AnimationBehavior.jinit_0 (this)
  this)

    
(defun AnimationBehavior.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AnimationBehavior.jstatic_instance)))))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this AnimationBehavior))
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "AnimationBehavior" "org.allbinary.animation")

