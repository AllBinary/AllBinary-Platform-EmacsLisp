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
;;;; package org.allbinary.input.automation.module

(defclass InputAutomationModuleData (JObject)
  ())

(defvar InputAutomationModuleData.jcell_NAME :jnone)
(defun InputAutomationModuleData.jstatic_NAME ()
  (when (eq InputAutomationModuleData.jcell_NAME :jnone) (setq InputAutomationModuleData.jcell_NAME nil) (setq InputAutomationModuleData.jcell_NAME "INPUT_AUTOMATION_MODULE"))
  InputAutomationModuleData.jcell_NAME)
(defun InputAutomationModuleData.jset_NAME (value) (setq InputAutomationModuleData.jcell_NAME value))
(gv-define-simple-setter InputAutomationModuleData.jstatic_NAME InputAutomationModuleData.jset_NAME)

(defvar InputAutomationModuleData.jcell_MODULE_NAME_END :jnone)
(defun InputAutomationModuleData.jstatic_MODULE_NAME_END ()
  (when (eq InputAutomationModuleData.jcell_MODULE_NAME_END :jnone) (setq InputAutomationModuleData.jcell_MODULE_NAME_END nil) (setq InputAutomationModuleData.jcell_MODULE_NAME_END " Module"))
  InputAutomationModuleData.jcell_MODULE_NAME_END)
(defun InputAutomationModuleData.jset_MODULE_NAME_END (value) (setq InputAutomationModuleData.jcell_MODULE_NAME_END value))
(gv-define-simple-setter InputAutomationModuleData.jstatic_MODULE_NAME_END InputAutomationModuleData.jset_MODULE_NAME_END)

    
(defun InputAutomationModuleData.jnew_0 ()
  (let ((this (make-instance 'InputAutomationModuleData)))
    (InputAutomationModuleData.jinit_0 this)
    this))

(defun InputAutomationModuleData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "InputAutomationModuleData" "org.allbinary.input.automation.module")

