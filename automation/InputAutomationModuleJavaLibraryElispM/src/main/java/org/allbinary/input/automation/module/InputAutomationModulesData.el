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

(defclass InputAutomationModulesData (JObject)
  ())

(defvar InputAutomationModulesData.jcell_NAME :jnone)
(defun InputAutomationModulesData.jstatic_NAME ()
  (when (eq InputAutomationModulesData.jcell_NAME :jnone) (setq InputAutomationModulesData.jcell_NAME nil) (setq InputAutomationModulesData.jcell_NAME "INPUT_AUTOMATION_MODULES"))
  InputAutomationModulesData.jcell_NAME)
(defun InputAutomationModulesData.jset_NAME (value) (setq InputAutomationModulesData.jcell_NAME value))
(gv-define-simple-setter InputAutomationModulesData.jstatic_NAME InputAutomationModulesData.jset_NAME)

    
(defun InputAutomationModulesData.jnew_0 ()
  (let ((this (make-instance 'InputAutomationModulesData)))
    (InputAutomationModulesData.jinit_0 this)
    this))

(defun InputAutomationModulesData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "InputAutomationModulesData" "org.allbinary.input.automation.module")

