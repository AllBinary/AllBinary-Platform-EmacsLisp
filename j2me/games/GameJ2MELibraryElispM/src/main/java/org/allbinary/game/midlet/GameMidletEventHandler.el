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

(defclass GameMidletEventHandler (BasicEventHandler)
  ())

(defvar GameMidletEventHandler.jcell_gameKeyEventHandler :jnone)
(defun GameMidletEventHandler.jstatic_gameKeyEventHandler ()
  (when (eq GameMidletEventHandler.jcell_gameKeyEventHandler :jnone) (setq GameMidletEventHandler.jcell_gameKeyEventHandler nil) (setq GameMidletEventHandler.jcell_gameKeyEventHandler (GameMidletEventHandler.jnew_0)))
  GameMidletEventHandler.jcell_gameKeyEventHandler)
(defun GameMidletEventHandler.jset_gameKeyEventHandler (value) (setq GameMidletEventHandler.jcell_gameKeyEventHandler value))
(gv-define-simple-setter GameMidletEventHandler.jstatic_gameKeyEventHandler GameMidletEventHandler.jset_gameKeyEventHandler)

    
(defun GameMidletEventHandler.jnew_0 ()
  (let ((this (make-instance 'GameMidletEventHandler)))
    (GameMidletEventHandler.jinit_0 this)
    this))

(defun GameMidletEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun GameMidletEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameMidletEventHandler.jstatic_gameKeyEventHandler)))))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this GameMidletEventHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_gameMidletEventListener)
    (cl-block jreturn
        (setf l_gameMidletEventListener l_eventListenerInterface)
        (jm_onGameEnd_1 l_gameMidletEventListener l_eventObject)))))
(JR.inheritStatics "GameMidletEventHandler" "BasicEventHandler")


(JR.classPackage "GameMidletEventHandler" "org.allbinary.game.midlet")

