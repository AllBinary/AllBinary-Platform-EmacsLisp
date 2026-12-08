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
;;;; package org.allbinary.game.configuration.persistance

(defclass GamePersistanceStrings (JObject)
  ((f_SAVED_GAME_RECORD_ID :initform nil)
   (f_SAVED_GAME_CONFIGURATION_RECORD_ID :initform nil)
   (f_DEFAULT_INPUT_MAPPING_RECORD_ID :initform nil)
   (f_SAVED_INPUT_CONFIGURATION_RECORD_ID :initform nil)))

(defvar GamePersistanceStrings.jcell_instance :jnone)
(defun GamePersistanceStrings.jstatic_instance ()
  (when (eq GamePersistanceStrings.jcell_instance :jnone) (setq GamePersistanceStrings.jcell_instance nil) (setq GamePersistanceStrings.jcell_instance (GamePersistanceStrings.jnew_0)))
  GamePersistanceStrings.jcell_instance)
(defun GamePersistanceStrings.jset_instance (value) (setq GamePersistanceStrings.jcell_instance value))
(gv-define-simple-setter GamePersistanceStrings.jstatic_instance GamePersistanceStrings.jset_instance)

(defun GamePersistanceStrings.jnew_0 ()
  (let ((this (make-instance 'GamePersistanceStrings)))
    (GamePersistanceStrings.jinit_0 this)
    this))

(defun GamePersistanceStrings.jinit_0 (this)
    (setf (slot-value this 'f_SAVED_GAME_RECORD_ID) "_SG")
    (setf (slot-value this 'f_SAVED_GAME_CONFIGURATION_RECORD_ID) "_SGC")
    (setf (slot-value this 'f_DEFAULT_INPUT_MAPPING_RECORD_ID) "_DIM")
    (setf (slot-value this 'f_SAVED_INPUT_CONFIGURATION_RECORD_ID) "_SIC")
  this)

    
(defun GamePersistanceStrings.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GamePersistanceStrings.jstatic_instance)))))


(JR.classPackage "GamePersistanceStrings" "org.allbinary.game.configuration.persistance")

