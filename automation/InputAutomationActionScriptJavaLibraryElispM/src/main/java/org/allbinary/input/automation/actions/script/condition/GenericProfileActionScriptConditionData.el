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
;;;; package org.allbinary.input.automation.actions.script.condition

(defclass GenericProfileActionScriptConditionData (JObject)
  ())

(defvar GenericProfileActionScriptConditionData.jcell_NAME :jnone)
(defun GenericProfileActionScriptConditionData.jstatic_NAME ()
  (when (eq GenericProfileActionScriptConditionData.jcell_NAME :jnone) (setq GenericProfileActionScriptConditionData.jcell_NAME nil) (setq GenericProfileActionScriptConditionData.jcell_NAME "GENERIC_CONFIGURATION_PROFILE_ACTION_IF_NAME"))
  GenericProfileActionScriptConditionData.jcell_NAME)
(defun GenericProfileActionScriptConditionData.jset_NAME (value) (setq GenericProfileActionScriptConditionData.jcell_NAME value))
(gv-define-simple-setter GenericProfileActionScriptConditionData.jstatic_NAME GenericProfileActionScriptConditionData.jset_NAME)

    
(defun GenericProfileActionScriptConditionData.jnew_0 ()
  (let ((this (make-instance 'GenericProfileActionScriptConditionData)))
    (GenericProfileActionScriptConditionData.jinit_0 this)
    this))

(defun GenericProfileActionScriptConditionData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "GenericProfileActionScriptConditionData" "org.allbinary.input.automation.actions.script.condition")

