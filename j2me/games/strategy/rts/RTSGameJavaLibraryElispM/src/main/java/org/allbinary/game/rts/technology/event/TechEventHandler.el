;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.rts.technology.event

(defclass TechEventHandler (BasicEventHandler)
  ())

(defvar TechEventHandler.jcell_eventHandler :jnone)
(defun TechEventHandler.jstatic_eventHandler ()
  (when (eq TechEventHandler.jcell_eventHandler :jnone) (setq TechEventHandler.jcell_eventHandler nil) (setq TechEventHandler.jcell_eventHandler (TechEventHandler.jnew_0)))
  TechEventHandler.jcell_eventHandler)
(defun TechEventHandler.jset_eventHandler (value) (setq TechEventHandler.jcell_eventHandler value))
(gv-define-simple-setter TechEventHandler.jstatic_eventHandler TechEventHandler.jset_eventHandler)

    
(defun TechEventHandler.jnew_0 ()
  (let ((this (make-instance 'TechEventHandler)))
    (TechEventHandler.jinit_0 this)
    this))

(defun TechEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun TechEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TechEventHandler.jstatic_eventHandler)))))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this TechEventHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_techEventListenerInterface)
    (cl-block jreturn
        (setf l_techEventListenerInterface l_eventListenerInterface)
        (jm_onTechEvent_1 l_techEventListenerInterface l_eventObject)))))
(JR.inheritStatics "TechEventHandler" "BasicEventHandler")


(JR.classPackage "TechEventHandler" "org.allbinary.game.rts.technology.event")

