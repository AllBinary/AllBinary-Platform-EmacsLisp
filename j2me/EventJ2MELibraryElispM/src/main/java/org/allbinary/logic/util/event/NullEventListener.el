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
;;;; package org.allbinary.logic.util.event

(defclass NullEventListener (JObject)
  ())

(JR.registerInterfaces (quote NullEventListener) (quote (EventListenerInterface )))

(defvar NullEventListener.jcell_NULL_EVENT_LISTENER :jnone)
(defun NullEventListener.jstatic_NULL_EVENT_LISTENER ()
  (when (eq NullEventListener.jcell_NULL_EVENT_LISTENER :jnone) (setq NullEventListener.jcell_NULL_EVENT_LISTENER nil) (setq NullEventListener.jcell_NULL_EVENT_LISTENER (NullEventListener.jnew_0)))
  NullEventListener.jcell_NULL_EVENT_LISTENER)
(defun NullEventListener.jset_NULL_EVENT_LISTENER (value) (setq NullEventListener.jcell_NULL_EVENT_LISTENER value))
(gv-define-simple-setter NullEventListener.jstatic_NULL_EVENT_LISTENER NullEventListener.jset_NULL_EVENT_LISTENER)

(defun NullEventListener.jnew_0 ()
  (let ((this (make-instance 'NullEventListener)))
    (NullEventListener.jinit_0 this)
    this))

(defun NullEventListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this NullEventListener) l_eventObject)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullEventListener" "EventListenerInterface")


(JR.classPackage "NullEventListener" "org.allbinary.logic.util.event")

