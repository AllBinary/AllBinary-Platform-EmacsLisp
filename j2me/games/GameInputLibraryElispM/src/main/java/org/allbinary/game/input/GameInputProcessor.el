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
;;;; package org.allbinary.game.input

(defclass GameInputProcessor (JObject)
  ())

(defvar GameInputProcessor.jcell_instance :jnone)
(defun GameInputProcessor.jstatic_instance ()
  (when (eq GameInputProcessor.jcell_instance :jnone) (setq GameInputProcessor.jcell_instance nil) (setq GameInputProcessor.jcell_instance (GameInputProcessor.jnew_0)))
  GameInputProcessor.jcell_instance)
(defun GameInputProcessor.jset_instance (value) (setq GameInputProcessor.jcell_instance value))
(gv-define-simple-setter GameInputProcessor.jstatic_instance GameInputProcessor.jset_instance)

    
(defun GameInputProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameInputProcessor.jstatic_instance)))))

    
(defun GameInputProcessor.jnew_0 ()
  (let ((this (make-instance 'GameInputProcessor)))
    (GameInputProcessor.jinit_0 this)
    this))

(defun GameInputProcessor.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_processEvent_2) (cl-defgeneric jm_processEvent_2 (this p1 p2)))
(cl-defmethod jm_processEvent_2 ((this GameInputProcessor) l_allbinaryLayerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processReleasedEvent_2) (cl-defgeneric jm_processReleasedEvent_2 (this p1 p2)))
(cl-defmethod jm_processReleasedEvent_2 ((this GameInputProcessor) l_allbinaryLayerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processAnalog_3) (cl-defgeneric jm_processAnalog_3 (this p1 p2 p3)))
(cl-defmethod jm_processAnalog_3 ((this GameInputProcessor) l_allbinaryLayerManager l_gameKeyEvent l_analogValue)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this GameInputProcessor) l_allbinaryLayerManager l_keyAsInteger)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processReleased_2) (cl-defgeneric jm_processReleased_2 (this p1 p2)))
(cl-defmethod jm_processReleased_2 ((this GameInputProcessor) l_allbinaryLayerManager l_keyAsInteger)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "GameInputProcessor" "org.allbinary.game.input")

