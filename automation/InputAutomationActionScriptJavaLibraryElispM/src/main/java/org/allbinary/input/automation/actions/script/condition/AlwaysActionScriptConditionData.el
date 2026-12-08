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

(defclass AlwaysActionScriptConditionData (JObject)
  ())

(defvar AlwaysActionScriptConditionData.jcell_NAME :jnone)
(defun AlwaysActionScriptConditionData.jstatic_NAME ()
  (when (eq AlwaysActionScriptConditionData.jcell_NAME :jnone) (setq AlwaysActionScriptConditionData.jcell_NAME nil) (setq AlwaysActionScriptConditionData.jcell_NAME "ALWAYS_ACTION_CONDITION_NAME"))
  AlwaysActionScriptConditionData.jcell_NAME)
(defun AlwaysActionScriptConditionData.jset_NAME (value) (setq AlwaysActionScriptConditionData.jcell_NAME value))
(gv-define-simple-setter AlwaysActionScriptConditionData.jstatic_NAME AlwaysActionScriptConditionData.jset_NAME)

(defvar AlwaysActionScriptConditionData.jcell_IS_ON :jnone)
(defun AlwaysActionScriptConditionData.jstatic_IS_ON ()
  (when (eq AlwaysActionScriptConditionData.jcell_IS_ON :jnone) (setq AlwaysActionScriptConditionData.jcell_IS_ON nil) (setq AlwaysActionScriptConditionData.jcell_IS_ON "ALWAYS_ACTION_CONDITION_IS_ON"))
  AlwaysActionScriptConditionData.jcell_IS_ON)
(defun AlwaysActionScriptConditionData.jset_IS_ON (value) (setq AlwaysActionScriptConditionData.jcell_IS_ON value))
(gv-define-simple-setter AlwaysActionScriptConditionData.jstatic_IS_ON AlwaysActionScriptConditionData.jset_IS_ON)

    
(defun AlwaysActionScriptConditionData.jnew_0 ()
  (let ((this (make-instance 'AlwaysActionScriptConditionData)))
    (AlwaysActionScriptConditionData.jinit_0 this)
    this))

(defun AlwaysActionScriptConditionData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "AlwaysActionScriptConditionData" "org.allbinary.input.automation.actions.script.condition")

