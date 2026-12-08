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

(defclass NewInputAutomationModulesData (JObject)
  ())

(defvar NewInputAutomationModulesData.jcell_NAME :jnone)
(defun NewInputAutomationModulesData.jstatic_NAME ()
  (when (eq NewInputAutomationModulesData.jcell_NAME :jnone) (setq NewInputAutomationModulesData.jcell_NAME nil) (setq NewInputAutomationModulesData.jcell_NAME "NEW_INPUT_AUTOMATION_MODULES"))
  NewInputAutomationModulesData.jcell_NAME)
(defun NewInputAutomationModulesData.jset_NAME (value) (setq NewInputAutomationModulesData.jcell_NAME value))
(gv-define-simple-setter NewInputAutomationModulesData.jstatic_NAME NewInputAutomationModulesData.jset_NAME)

    
(defun NewInputAutomationModulesData.jnew_0 ()
  (let ((this (make-instance 'NewInputAutomationModulesData)))
    (NewInputAutomationModulesData.jinit_0 this)
    this))

(defun NewInputAutomationModulesData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "NewInputAutomationModulesData" "org.allbinary.input.automation.module")

