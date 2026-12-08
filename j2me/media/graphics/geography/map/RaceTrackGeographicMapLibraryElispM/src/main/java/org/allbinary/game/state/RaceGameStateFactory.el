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
;;;; package org.allbinary.game.state

(defclass RaceGameStateFactory (JObject)
  ((f_START_GAME_STATE :initform nil)
   (f_YELLOW_LIGHT_GAME_STATE :initform nil)
   (f_RED_LIGHT_GAME_STATE :initform nil)))

(defvar RaceGameStateFactory.jcell_instance :jnone)
(defun RaceGameStateFactory.jstatic_instance ()
  (when (eq RaceGameStateFactory.jcell_instance :jnone) (setq RaceGameStateFactory.jcell_instance nil) (setq RaceGameStateFactory.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  RaceGameStateFactory.jcell_instance)
(defun RaceGameStateFactory.jset_instance (value) (setq RaceGameStateFactory.jcell_instance value))
(gv-define-simple-setter RaceGameStateFactory.jstatic_instance RaceGameStateFactory.jset_instance)

(defun RaceGameStateFactory.jnew_0 ()
  (let ((this (make-instance 'RaceGameStateFactory)))
    (RaceGameStateFactory.jinit_0 this)
    this))

(defun RaceGameStateFactory.jinit_0 (this)
    (setf (slot-value this 'f_START_GAME_STATE) (jm_createGameState_1 (GameStateFactory.jm_getInstance_0) "START_GAME_STATE"))
    (setf (slot-value this 'f_YELLOW_LIGHT_GAME_STATE) (jm_createGameState_1 (GameStateFactory.jm_getInstance_0) "YELLOW_LIGHT_GAME_STATE"))
    (setf (slot-value this 'f_RED_LIGHT_GAME_STATE) (jm_createGameState_1 (GameStateFactory.jm_getInstance_0) "RED_LIGHT_GAME_STATE"))
  this)

    
(defun RaceGameStateFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (RaceGameStateFactory.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (RaceGameStateFactory.jstatic_instance) (RaceGameStateFactory.jnew_0))))
        (cl-return-from jreturn (RaceGameStateFactory.jstatic_instance)))))


(JR.classPackage "RaceGameStateFactory" "org.allbinary.game.state")

