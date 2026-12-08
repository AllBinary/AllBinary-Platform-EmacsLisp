;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.game.health

(defclass NullHealthListener (JObject)
  ())

(JR.registerInterfaces (quote NullHealthListener) (quote (HealthListenerInterface )))

(defvar NullHealthListener.jcell_NULL_HEALTH_LISTENER :jnone)
(defun NullHealthListener.jstatic_NULL_HEALTH_LISTENER ()
  (when (eq NullHealthListener.jcell_NULL_HEALTH_LISTENER :jnone) (setq NullHealthListener.jcell_NULL_HEALTH_LISTENER nil) (setq NullHealthListener.jcell_NULL_HEALTH_LISTENER (NullHealthListener.jnew_0)))
  NullHealthListener.jcell_NULL_HEALTH_LISTENER)
(defun NullHealthListener.jset_NULL_HEALTH_LISTENER (value) (setq NullHealthListener.jcell_NULL_HEALTH_LISTENER value))
(gv-define-simple-setter NullHealthListener.jstatic_NULL_HEALTH_LISTENER NullHealthListener.jset_NULL_HEALTH_LISTENER)

(defun NullHealthListener.jnew_0 ()
  (let ((this (make-instance 'NullHealthListener)))
    (NullHealthListener.jinit_0 this)
    this))

(defun NullHealthListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onHealthChange_0) (cl-defgeneric jm_onHealthChange_0 (this)))
(cl-defmethod jm_onHealthChange_0 ((this NullHealthListener))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullHealthListener" "HealthListenerInterface")


(JR.classPackage "NullHealthListener" "org.allbinary.game.health")

