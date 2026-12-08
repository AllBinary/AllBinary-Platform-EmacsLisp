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
;;;; package org.allbinary.input.automation.module.actions.script.condition.processors.output

(defclass GenericProfileActionScriptOutputData (JObject)
  ())

(defvar GenericProfileActionScriptOutputData.jcell_NAME :jnone)
(defun GenericProfileActionScriptOutputData.jstatic_NAME ()
  (when (eq GenericProfileActionScriptOutputData.jcell_NAME :jnone) (setq GenericProfileActionScriptOutputData.jcell_NAME nil) (setq GenericProfileActionScriptOutputData.jcell_NAME "GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_NAME"))
  GenericProfileActionScriptOutputData.jcell_NAME)
(defun GenericProfileActionScriptOutputData.jset_NAME (value) (setq GenericProfileActionScriptOutputData.jcell_NAME value))
(gv-define-simple-setter GenericProfileActionScriptOutputData.jstatic_NAME GenericProfileActionScriptOutputData.jset_NAME)

(defvar GenericProfileActionScriptOutputData.jcell_TYPE :jnone)
(defun GenericProfileActionScriptOutputData.jstatic_TYPE ()
  (when (eq GenericProfileActionScriptOutputData.jcell_TYPE :jnone) (setq GenericProfileActionScriptOutputData.jcell_TYPE nil) (setq GenericProfileActionScriptOutputData.jcell_TYPE "GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_TYPE"))
  GenericProfileActionScriptOutputData.jcell_TYPE)
(defun GenericProfileActionScriptOutputData.jset_TYPE (value) (setq GenericProfileActionScriptOutputData.jcell_TYPE value))
(gv-define-simple-setter GenericProfileActionScriptOutputData.jstatic_TYPE GenericProfileActionScriptOutputData.jset_TYPE)

    
(defun GenericProfileActionScriptOutputData.jnew_0 ()
  (let ((this (make-instance 'GenericProfileActionScriptOutputData)))
    (GenericProfileActionScriptOutputData.jinit_0 this)
    this))

(defun GenericProfileActionScriptOutputData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "GenericProfileActionScriptOutputData" "org.allbinary.input.automation.module.actions.script.condition.processors.output")

