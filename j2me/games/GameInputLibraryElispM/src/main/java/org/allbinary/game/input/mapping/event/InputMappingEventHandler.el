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
;;;; package org.allbinary.game.input.mapping.event

(defclass InputMappingEventHandler (BasicEventHandler)
  ())

(defvar InputMappingEventHandler.jcell_gameKeyEventHandler :jnone)
(defun InputMappingEventHandler.jstatic_gameKeyEventHandler ()
  (when (eq InputMappingEventHandler.jcell_gameKeyEventHandler :jnone) (setq InputMappingEventHandler.jcell_gameKeyEventHandler nil) (setq InputMappingEventHandler.jcell_gameKeyEventHandler (InputMappingEventHandler.jnew_0)))
  InputMappingEventHandler.jcell_gameKeyEventHandler)
(defun InputMappingEventHandler.jset_gameKeyEventHandler (value) (setq InputMappingEventHandler.jcell_gameKeyEventHandler value))
(gv-define-simple-setter InputMappingEventHandler.jstatic_gameKeyEventHandler InputMappingEventHandler.jset_gameKeyEventHandler)

    
(defun InputMappingEventHandler.jnew_0 ()
  (let ((this (make-instance 'InputMappingEventHandler)))
    (InputMappingEventHandler.jinit_0 this)
    this))

(defun InputMappingEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun InputMappingEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InputMappingEventHandler.jstatic_gameKeyEventHandler)))))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this InputMappingEventHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_inputMappingEventListenerInterface)
    (cl-block jreturn
        (setf l_inputMappingEventListenerInterface l_eventListenerInterface)
        (jm_onInputMappingEvent_1 l_inputMappingEventListenerInterface l_eventObject)))))
(JR.inheritStatics "InputMappingEventHandler" "BasicEventHandler")


(JR.classPackage "InputMappingEventHandler" "org.allbinary.game.input.mapping.event")

