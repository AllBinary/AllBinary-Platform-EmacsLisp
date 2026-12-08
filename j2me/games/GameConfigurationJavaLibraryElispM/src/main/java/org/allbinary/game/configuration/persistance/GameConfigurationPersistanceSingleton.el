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
;;;; package org.allbinary.game.configuration.persistance

(defclass GameConfigurationPersistanceSingleton (KeyValuePersistance)
  ())

(defvar GameConfigurationPersistanceSingleton.jcell_GAME_PERSISTANCE :jnone)
(defun GameConfigurationPersistanceSingleton.jstatic_GAME_PERSISTANCE ()
  (when (eq GameConfigurationPersistanceSingleton.jcell_GAME_PERSISTANCE :jnone) (setq GameConfigurationPersistanceSingleton.jcell_GAME_PERSISTANCE nil) (setq GameConfigurationPersistanceSingleton.jcell_GAME_PERSISTANCE (GameConfigurationPersistanceSingleton.jnew_0)))
  GameConfigurationPersistanceSingleton.jcell_GAME_PERSISTANCE)
(defun GameConfigurationPersistanceSingleton.jset_GAME_PERSISTANCE (value) (setq GameConfigurationPersistanceSingleton.jcell_GAME_PERSISTANCE value))
(gv-define-simple-setter GameConfigurationPersistanceSingleton.jstatic_GAME_PERSISTANCE GameConfigurationPersistanceSingleton.jset_GAME_PERSISTANCE)

    
(defun GameConfigurationPersistanceSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameConfigurationPersistanceSingleton.jstatic_GAME_PERSISTANCE)))))

    
(defun GameConfigurationPersistanceSingleton.jnew_0 ()
  (let ((this (make-instance 'GameConfigurationPersistanceSingleton)))
    (GameConfigurationPersistanceSingleton.jinit_0 this)
    this))

(defun GameConfigurationPersistanceSingleton.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "KeyValuePersistance" 1 this (slot-value (GamePersistanceStrings.jm_getInstance_0) 'f_SAVED_GAME_CONFIGURATION_RECORD_ID)) nil)))
  this)
(JR.inheritStatics "GameConfigurationPersistanceSingleton" "KeyValuePersistance")


(JR.classPackage "GameConfigurationPersistanceSingleton" "org.allbinary.game.configuration.persistance")

