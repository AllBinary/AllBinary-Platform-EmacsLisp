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
;;;; package org.allbinary.game.configuration.event

(defclass GameInitializedEventHandler (BasicEventHandler)
  ())

(defvar GameInitializedEventHandler.jcell_gameKeyEventHandler :jnone)
(defun GameInitializedEventHandler.jstatic_gameKeyEventHandler ()
  (when (eq GameInitializedEventHandler.jcell_gameKeyEventHandler :jnone) (setq GameInitializedEventHandler.jcell_gameKeyEventHandler nil) (setq GameInitializedEventHandler.jcell_gameKeyEventHandler (GameInitializedEventHandler.jnew_0)))
  GameInitializedEventHandler.jcell_gameKeyEventHandler)
(defun GameInitializedEventHandler.jset_gameKeyEventHandler (value) (setq GameInitializedEventHandler.jcell_gameKeyEventHandler value))
(gv-define-simple-setter GameInitializedEventHandler.jstatic_gameKeyEventHandler GameInitializedEventHandler.jset_gameKeyEventHandler)

    
(defun GameInitializedEventHandler.jnew_0 ()
  (let ((this (make-instance 'GameInitializedEventHandler)))
    (GameInitializedEventHandler.jinit_0 this)
    this))

(defun GameInitializedEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun GameInitializedEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameInitializedEventHandler.jstatic_gameKeyEventHandler)))))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this GameInitializedEventHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_gameInitializedListenerInterface)
    (cl-block jreturn
        (setf l_gameInitializedListenerInterface l_eventListenerInterface)
        (jm_onGameInitialized_1 l_gameInitializedListenerInterface l_eventObject)))))
(JR.inheritStatics "GameInitializedEventHandler" "BasicEventHandler")


(JR.classPackage "GameInitializedEventHandler" "org.allbinary.game.configuration.event")

