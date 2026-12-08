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
;;;; package org.allbinary.game.input.mapping.event

(defclass NullInputMappingEventListener (JObject)
  ())

(JR.registerInterfaces (quote NullInputMappingEventListener) (quote (InputMappingEventListenerInterface )))

(defvar NullInputMappingEventListener.jcell_NULL_INPUT_MAPPING_EVENT_LISTENER :jnone)
(defun NullInputMappingEventListener.jstatic_NULL_INPUT_MAPPING_EVENT_LISTENER ()
  (when (eq NullInputMappingEventListener.jcell_NULL_INPUT_MAPPING_EVENT_LISTENER :jnone) (setq NullInputMappingEventListener.jcell_NULL_INPUT_MAPPING_EVENT_LISTENER nil) (setq NullInputMappingEventListener.jcell_NULL_INPUT_MAPPING_EVENT_LISTENER (NullInputMappingEventListener.jnew_0)))
  NullInputMappingEventListener.jcell_NULL_INPUT_MAPPING_EVENT_LISTENER)
(defun NullInputMappingEventListener.jset_NULL_INPUT_MAPPING_EVENT_LISTENER (value) (setq NullInputMappingEventListener.jcell_NULL_INPUT_MAPPING_EVENT_LISTENER value))
(gv-define-simple-setter NullInputMappingEventListener.jstatic_NULL_INPUT_MAPPING_EVENT_LISTENER NullInputMappingEventListener.jset_NULL_INPUT_MAPPING_EVENT_LISTENER)

(defun NullInputMappingEventListener.jnew_0 ()
  (let ((this (make-instance 'NullInputMappingEventListener)))
    (NullInputMappingEventListener.jinit_0 this)
    this))

(defun NullInputMappingEventListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onInputMappingEvent_1) (cl-defgeneric jm_onInputMappingEvent_1 (this p1)))
(cl-defmethod jm_onInputMappingEvent_1 ((this NullInputMappingEventListener) l_inputMappingEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this NullInputMappingEventListener) l_eventObject)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullInputMappingEventListener" "InputMappingEventListenerInterface")


(JR.classPackage "NullInputMappingEventListener" "org.allbinary.game.input.mapping.event")

