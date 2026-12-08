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
;;;; package org.allbinary.animation

(defclass AnimationEventHandler (BasicEventHandler)
  ())

(defvar AnimationEventHandler.jcell_eventHandler :jnone)
(defun AnimationEventHandler.jstatic_eventHandler ()
  (when (eq AnimationEventHandler.jcell_eventHandler :jnone) (setq AnimationEventHandler.jcell_eventHandler nil) (setq AnimationEventHandler.jcell_eventHandler (AnimationEventHandler.jnew_0)))
  AnimationEventHandler.jcell_eventHandler)
(defun AnimationEventHandler.jset_eventHandler (value) (setq AnimationEventHandler.jcell_eventHandler value))
(gv-define-simple-setter AnimationEventHandler.jstatic_eventHandler AnimationEventHandler.jset_eventHandler)

    
(defun AnimationEventHandler.jnew_0 ()
  (let ((this (make-instance 'AnimationEventHandler)))
    (AnimationEventHandler.jinit_0 this)
    this))

(defun AnimationEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun AnimationEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AnimationEventHandler.jstatic_eventHandler)))))
(JR.inheritStatics "AnimationEventHandler" "BasicEventHandler")


(JR.classPackage "AnimationEventHandler" "org.allbinary.animation")

