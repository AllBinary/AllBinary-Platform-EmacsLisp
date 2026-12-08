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

(defclass GamePersistanceSingleton (KeyValuePersistance)
  ())

(defvar GamePersistanceSingleton.jcell_GAME_PERSISTANCE :jnone)
(defun GamePersistanceSingleton.jstatic_GAME_PERSISTANCE ()
  (when (eq GamePersistanceSingleton.jcell_GAME_PERSISTANCE :jnone) (setq GamePersistanceSingleton.jcell_GAME_PERSISTANCE nil) (setq GamePersistanceSingleton.jcell_GAME_PERSISTANCE (GamePersistanceSingleton.jnew_0)))
  GamePersistanceSingleton.jcell_GAME_PERSISTANCE)
(defun GamePersistanceSingleton.jset_GAME_PERSISTANCE (value) (setq GamePersistanceSingleton.jcell_GAME_PERSISTANCE value))
(gv-define-simple-setter GamePersistanceSingleton.jstatic_GAME_PERSISTANCE GamePersistanceSingleton.jset_GAME_PERSISTANCE)

    
(defun GamePersistanceSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GamePersistanceSingleton.jstatic_GAME_PERSISTANCE)))))

    
(defun GamePersistanceSingleton.jnew_0 ()
  (let ((this (make-instance 'GamePersistanceSingleton)))
    (GamePersistanceSingleton.jinit_0 this)
    this))

(defun GamePersistanceSingleton.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "KeyValuePersistance" 1 this (slot-value (GamePersistanceStrings.jm_getInstance_0) 'f_SAVED_GAME_RECORD_ID)) nil)))
  this)
(JR.inheritStatics "GamePersistanceSingleton" "KeyValuePersistance")


(JR.classPackage "GamePersistanceSingleton" "org.allbinary.game.configuration.persistance")

