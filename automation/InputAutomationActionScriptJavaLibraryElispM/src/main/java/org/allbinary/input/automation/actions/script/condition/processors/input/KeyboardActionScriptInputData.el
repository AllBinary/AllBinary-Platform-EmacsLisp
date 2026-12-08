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
;;;; package org.allbinary.input.automation.actions.script.condition.processors.input

(defclass KeyboardActionScriptInputData (JObject)
  ())

(defvar KeyboardActionScriptInputData.jcell_NAME :jnone)
(defun KeyboardActionScriptInputData.jstatic_NAME ()
  (when (eq KeyboardActionScriptInputData.jcell_NAME :jnone) (setq KeyboardActionScriptInputData.jcell_NAME nil) (setq KeyboardActionScriptInputData.jcell_NAME "KEY_ACTION_INPUT_NAME"))
  KeyboardActionScriptInputData.jcell_NAME)
(defun KeyboardActionScriptInputData.jset_NAME (value) (setq KeyboardActionScriptInputData.jcell_NAME value))
(gv-define-simple-setter KeyboardActionScriptInputData.jstatic_NAME KeyboardActionScriptInputData.jset_NAME)

(defvar KeyboardActionScriptInputData.jcell_KEY :jnone)
(defun KeyboardActionScriptInputData.jstatic_KEY ()
  (when (eq KeyboardActionScriptInputData.jcell_KEY :jnone) (setq KeyboardActionScriptInputData.jcell_KEY nil) (setq KeyboardActionScriptInputData.jcell_KEY "KEY_ACTION_INPUT_KEY"))
  KeyboardActionScriptInputData.jcell_KEY)
(defun KeyboardActionScriptInputData.jset_KEY (value) (setq KeyboardActionScriptInputData.jcell_KEY value))
(gv-define-simple-setter KeyboardActionScriptInputData.jstatic_KEY KeyboardActionScriptInputData.jset_KEY)

(defvar KeyboardActionScriptInputData.jcell_DELAY_BETWEEN_KEYS :jnone)
(defun KeyboardActionScriptInputData.jstatic_DELAY_BETWEEN_KEYS ()
  (when (eq KeyboardActionScriptInputData.jcell_DELAY_BETWEEN_KEYS :jnone) (setq KeyboardActionScriptInputData.jcell_DELAY_BETWEEN_KEYS nil) (setq KeyboardActionScriptInputData.jcell_DELAY_BETWEEN_KEYS "KEY_ACTION_INPUT_DELAY_BETWEEN_KEYS"))
  KeyboardActionScriptInputData.jcell_DELAY_BETWEEN_KEYS)
(defun KeyboardActionScriptInputData.jset_DELAY_BETWEEN_KEYS (value) (setq KeyboardActionScriptInputData.jcell_DELAY_BETWEEN_KEYS value))
(gv-define-simple-setter KeyboardActionScriptInputData.jstatic_DELAY_BETWEEN_KEYS KeyboardActionScriptInputData.jset_DELAY_BETWEEN_KEYS)

(defvar KeyboardActionScriptInputData.jcell_PRESS :jnone)
(defun KeyboardActionScriptInputData.jstatic_PRESS ()
  (when (eq KeyboardActionScriptInputData.jcell_PRESS :jnone) (setq KeyboardActionScriptInputData.jcell_PRESS nil) (setq KeyboardActionScriptInputData.jcell_PRESS "KEY_ACTION_INPUT_PRESS"))
  KeyboardActionScriptInputData.jcell_PRESS)
(defun KeyboardActionScriptInputData.jset_PRESS (value) (setq KeyboardActionScriptInputData.jcell_PRESS value))
(gv-define-simple-setter KeyboardActionScriptInputData.jstatic_PRESS KeyboardActionScriptInputData.jset_PRESS)

(defvar KeyboardActionScriptInputData.jcell_RELEASE :jnone)
(defun KeyboardActionScriptInputData.jstatic_RELEASE ()
  (when (eq KeyboardActionScriptInputData.jcell_RELEASE :jnone) (setq KeyboardActionScriptInputData.jcell_RELEASE nil) (setq KeyboardActionScriptInputData.jcell_RELEASE "KEY_ACTION_INPUT_RELEASE"))
  KeyboardActionScriptInputData.jcell_RELEASE)
(defun KeyboardActionScriptInputData.jset_RELEASE (value) (setq KeyboardActionScriptInputData.jcell_RELEASE value))
(gv-define-simple-setter KeyboardActionScriptInputData.jstatic_RELEASE KeyboardActionScriptInputData.jset_RELEASE)

    
(defun KeyboardActionScriptInputData.jnew_0 ()
  (let ((this (make-instance 'KeyboardActionScriptInputData)))
    (KeyboardActionScriptInputData.jinit_0 this)
    this))

(defun KeyboardActionScriptInputData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "KeyboardActionScriptInputData" "org.allbinary.input.automation.actions.script.condition.processors.input")

