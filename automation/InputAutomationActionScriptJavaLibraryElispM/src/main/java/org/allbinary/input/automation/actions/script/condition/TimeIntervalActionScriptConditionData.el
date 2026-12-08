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

(defclass TimeIntervalActionScriptConditionData (JObject)
  ())

(defvar TimeIntervalActionScriptConditionData.jcell_NAME :jnone)
(defun TimeIntervalActionScriptConditionData.jstatic_NAME ()
  (when (eq TimeIntervalActionScriptConditionData.jcell_NAME :jnone) (setq TimeIntervalActionScriptConditionData.jcell_NAME nil) (setq TimeIntervalActionScriptConditionData.jcell_NAME "TIME_INTERVAL_ACTION_CONDITION_NAME"))
  TimeIntervalActionScriptConditionData.jcell_NAME)
(defun TimeIntervalActionScriptConditionData.jset_NAME (value) (setq TimeIntervalActionScriptConditionData.jcell_NAME value))
(gv-define-simple-setter TimeIntervalActionScriptConditionData.jstatic_NAME TimeIntervalActionScriptConditionData.jset_NAME)

(defvar TimeIntervalActionScriptConditionData.jcell_TIME :jnone)
(defun TimeIntervalActionScriptConditionData.jstatic_TIME ()
  (when (eq TimeIntervalActionScriptConditionData.jcell_TIME :jnone) (setq TimeIntervalActionScriptConditionData.jcell_TIME nil) (setq TimeIntervalActionScriptConditionData.jcell_TIME "TIME_INTERVAL_ACTION_CONDITION_TIME"))
  TimeIntervalActionScriptConditionData.jcell_TIME)
(defun TimeIntervalActionScriptConditionData.jset_TIME (value) (setq TimeIntervalActionScriptConditionData.jcell_TIME value))
(gv-define-simple-setter TimeIntervalActionScriptConditionData.jstatic_TIME TimeIntervalActionScriptConditionData.jset_TIME)

    
(defun TimeIntervalActionScriptConditionData.jnew_0 ()
  (let ((this (make-instance 'TimeIntervalActionScriptConditionData)))
    (TimeIntervalActionScriptConditionData.jinit_0 this)
    this))

(defun TimeIntervalActionScriptConditionData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "TimeIntervalActionScriptConditionData" "org.allbinary.input.automation.actions.script.condition")

