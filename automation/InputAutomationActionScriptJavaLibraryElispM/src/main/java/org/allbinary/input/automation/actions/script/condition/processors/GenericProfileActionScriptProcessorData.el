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
;;;; package org.allbinary.input.automation.actions.script.condition.processors

(defclass GenericProfileActionScriptProcessorData (JObject)
  ())

(defvar GenericProfileActionScriptProcessorData.jcell_NAME :jnone)
(defun GenericProfileActionScriptProcessorData.jstatic_NAME ()
  (when (eq GenericProfileActionScriptProcessorData.jcell_NAME :jnone) (setq GenericProfileActionScriptProcessorData.jcell_NAME nil) (setq GenericProfileActionScriptProcessorData.jcell_NAME "GENERIC_CONFIGURATION_PROFILE_ACTION_PROCESSOR_NAME"))
  GenericProfileActionScriptProcessorData.jcell_NAME)
(defun GenericProfileActionScriptProcessorData.jset_NAME (value) (setq GenericProfileActionScriptProcessorData.jcell_NAME value))
(gv-define-simple-setter GenericProfileActionScriptProcessorData.jstatic_NAME GenericProfileActionScriptProcessorData.jset_NAME)

    
(defun GenericProfileActionScriptProcessorData.jnew_0 ()
  (let ((this (make-instance 'GenericProfileActionScriptProcessorData)))
    (GenericProfileActionScriptProcessorData.jinit_0 this)
    this))

(defun GenericProfileActionScriptProcessorData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "GenericProfileActionScriptProcessorData" "org.allbinary.input.automation.actions.script.condition.processors")

