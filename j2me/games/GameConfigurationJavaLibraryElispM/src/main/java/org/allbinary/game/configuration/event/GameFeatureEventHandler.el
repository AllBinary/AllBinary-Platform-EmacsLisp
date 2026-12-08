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

(defclass GameFeatureEventHandler (BasicEventHandler)
  ())

(defvar GameFeatureEventHandler.jcell_gameKeyEventHandler :jnone)
(defun GameFeatureEventHandler.jstatic_gameKeyEventHandler ()
  (when (eq GameFeatureEventHandler.jcell_gameKeyEventHandler :jnone) (setq GameFeatureEventHandler.jcell_gameKeyEventHandler nil) (setq GameFeatureEventHandler.jcell_gameKeyEventHandler (GameFeatureEventHandler.jnew_0)))
  GameFeatureEventHandler.jcell_gameKeyEventHandler)
(defun GameFeatureEventHandler.jset_gameKeyEventHandler (value) (setq GameFeatureEventHandler.jcell_gameKeyEventHandler value))
(gv-define-simple-setter GameFeatureEventHandler.jstatic_gameKeyEventHandler GameFeatureEventHandler.jset_gameKeyEventHandler)

    
(defun GameFeatureEventHandler.jnew_0 ()
  (let ((this (make-instance 'GameFeatureEventHandler)))
    (GameFeatureEventHandler.jinit_0 this)
    this))

(defun GameFeatureEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun GameFeatureEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameFeatureEventHandler.jstatic_gameKeyEventHandler)))))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this GameFeatureEventHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_gameFeatureListenerInterface)
    (cl-block jreturn
        (setf l_gameFeatureListenerInterface l_eventListenerInterface)
        (jm_onGameFeatureChange_1 l_gameFeatureListenerInterface l_eventObject)))))
(JR.inheritStatics "GameFeatureEventHandler" "BasicEventHandler")


(JR.classPackage "GameFeatureEventHandler" "org.allbinary.game.configuration.event")

