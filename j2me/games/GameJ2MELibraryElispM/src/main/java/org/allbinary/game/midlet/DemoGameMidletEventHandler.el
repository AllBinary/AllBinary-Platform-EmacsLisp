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
;;;; package org.allbinary.game.midlet

(defclass DemoGameMidletEventHandler (BasicEventHandler)
  ())

(defvar DemoGameMidletEventHandler.jcell_gameKeyEventHandler :jnone)
(defun DemoGameMidletEventHandler.jstatic_gameKeyEventHandler ()
  (when (eq DemoGameMidletEventHandler.jcell_gameKeyEventHandler :jnone) (setq DemoGameMidletEventHandler.jcell_gameKeyEventHandler nil) (setq DemoGameMidletEventHandler.jcell_gameKeyEventHandler (DemoGameMidletEventHandler.jnew_0)))
  DemoGameMidletEventHandler.jcell_gameKeyEventHandler)
(defun DemoGameMidletEventHandler.jset_gameKeyEventHandler (value) (setq DemoGameMidletEventHandler.jcell_gameKeyEventHandler value))
(gv-define-simple-setter DemoGameMidletEventHandler.jstatic_gameKeyEventHandler DemoGameMidletEventHandler.jset_gameKeyEventHandler)

    
(defun DemoGameMidletEventHandler.jnew_0 ()
  (let ((this (make-instance 'DemoGameMidletEventHandler)))
    (DemoGameMidletEventHandler.jinit_0 this)
    this))

(defun DemoGameMidletEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun DemoGameMidletEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DemoGameMidletEventHandler.jstatic_gameKeyEventHandler)))))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this DemoGameMidletEventHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_demoGameMidletEventListener)
    (cl-block jreturn
        (setf l_demoGameMidletEventListener l_eventListenerInterface)
        (jm_onDemoGameMidletEvent_1 l_demoGameMidletEventListener l_eventObject)))))
(JR.inheritStatics "DemoGameMidletEventHandler" "BasicEventHandler")


(JR.classPackage "DemoGameMidletEventHandler" "org.allbinary.game.midlet")

