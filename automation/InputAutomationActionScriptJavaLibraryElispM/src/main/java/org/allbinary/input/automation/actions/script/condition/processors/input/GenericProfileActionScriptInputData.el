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

(defclass GenericProfileActionScriptInputData (JObject)
  ())

(defvar GenericProfileActionScriptInputData.jcell_NAME :jnone)
(defun GenericProfileActionScriptInputData.jstatic_NAME ()
  (when (eq GenericProfileActionScriptInputData.jcell_NAME :jnone) (setq GenericProfileActionScriptInputData.jcell_NAME nil) (setq GenericProfileActionScriptInputData.jcell_NAME "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_NAME"))
  GenericProfileActionScriptInputData.jcell_NAME)
(defun GenericProfileActionScriptInputData.jset_NAME (value) (setq GenericProfileActionScriptInputData.jcell_NAME value))
(gv-define-simple-setter GenericProfileActionScriptInputData.jstatic_NAME GenericProfileActionScriptInputData.jset_NAME)

(defvar GenericProfileActionScriptInputData.jcell_TYPE :jnone)
(defun GenericProfileActionScriptInputData.jstatic_TYPE ()
  (when (eq GenericProfileActionScriptInputData.jcell_TYPE :jnone) (setq GenericProfileActionScriptInputData.jcell_TYPE nil) (setq GenericProfileActionScriptInputData.jcell_TYPE "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_TYPE"))
  GenericProfileActionScriptInputData.jcell_TYPE)
(defun GenericProfileActionScriptInputData.jset_TYPE (value) (setq GenericProfileActionScriptInputData.jcell_TYPE value))
(gv-define-simple-setter GenericProfileActionScriptInputData.jstatic_TYPE GenericProfileActionScriptInputData.jset_TYPE)

(defvar GenericProfileActionScriptInputData.jcell_DELAY :jnone)
(defun GenericProfileActionScriptInputData.jstatic_DELAY ()
  (when (eq GenericProfileActionScriptInputData.jcell_DELAY :jnone) (setq GenericProfileActionScriptInputData.jcell_DELAY nil) (setq GenericProfileActionScriptInputData.jcell_DELAY "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_DELAY"))
  GenericProfileActionScriptInputData.jcell_DELAY)
(defun GenericProfileActionScriptInputData.jset_DELAY (value) (setq GenericProfileActionScriptInputData.jcell_DELAY value))
(gv-define-simple-setter GenericProfileActionScriptInputData.jstatic_DELAY GenericProfileActionScriptInputData.jset_DELAY)

    
(defun GenericProfileActionScriptInputData.jnew_0 ()
  (let ((this (make-instance 'GenericProfileActionScriptInputData)))
    (GenericProfileActionScriptInputData.jinit_0 this)
    this))

(defun GenericProfileActionScriptInputData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "GenericProfileActionScriptInputData" "org.allbinary.input.automation.actions.script.condition.processors.input")

