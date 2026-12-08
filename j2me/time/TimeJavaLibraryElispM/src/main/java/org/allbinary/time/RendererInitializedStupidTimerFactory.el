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
;;;; package org.allbinary.time

(defclass RendererInitializedStupidTimerFactory (JObject)
  ())

(defvar RendererInitializedStupidTimerFactory.jcell_instance :jnone)
(defun RendererInitializedStupidTimerFactory.jstatic_instance ()
  (when (eq RendererInitializedStupidTimerFactory.jcell_instance :jnone) (setq RendererInitializedStupidTimerFactory.jcell_instance nil) (setq RendererInitializedStupidTimerFactory.jcell_instance (StupidTimer.jnew_0)))
  RendererInitializedStupidTimerFactory.jcell_instance)
(defun RendererInitializedStupidTimerFactory.jset_instance (value) (setq RendererInitializedStupidTimerFactory.jcell_instance value))
(gv-define-simple-setter RendererInitializedStupidTimerFactory.jstatic_instance RendererInitializedStupidTimerFactory.jset_instance)

(defun RendererInitializedStupidTimerFactory.jnew_0 ()
  (let ((this (make-instance 'RendererInitializedStupidTimerFactory)))
    (RendererInitializedStupidTimerFactory.jinit_0 this)
    this))

(defun RendererInitializedStupidTimerFactory.jinit_0 (this)
  this)

    
(defun RendererInitializedStupidTimerFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RendererInitializedStupidTimerFactory.jstatic_instance)))))


(JR.classPackage "RendererInitializedStupidTimerFactory" "org.allbinary.time")

