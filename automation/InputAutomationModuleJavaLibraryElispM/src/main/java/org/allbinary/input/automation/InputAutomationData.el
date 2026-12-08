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
;;;; package org.allbinary.input.automation

(defclass InputAutomationData (JObject)
  ())

(defvar InputAutomationData.jcell_NAME :jnone)
(defun InputAutomationData.jstatic_NAME ()
  (when (eq InputAutomationData.jcell_NAME :jnone) (setq InputAutomationData.jcell_NAME nil) (setq InputAutomationData.jcell_NAME "INPUT_AUTOMATION"))
  InputAutomationData.jcell_NAME)
(defun InputAutomationData.jset_NAME (value) (setq InputAutomationData.jcell_NAME value))
(gv-define-simple-setter InputAutomationData.jstatic_NAME InputAutomationData.jset_NAME)

(defvar InputAutomationData.jcell_INSTALLATION :jnone)
(defun InputAutomationData.jstatic_INSTALLATION ()
  (when (eq InputAutomationData.jcell_INSTALLATION :jnone) (setq InputAutomationData.jcell_INSTALLATION nil) (setq InputAutomationData.jcell_INSTALLATION "INPUT_AUTOMATION_INSTALLATION"))
  InputAutomationData.jcell_INSTALLATION)
(defun InputAutomationData.jset_INSTALLATION (value) (setq InputAutomationData.jcell_INSTALLATION value))
(gv-define-simple-setter InputAutomationData.jstatic_INSTALLATION InputAutomationData.jset_INSTALLATION)

    
(defun InputAutomationData.jnew_0 ()
  (let ((this (make-instance 'InputAutomationData)))
    (InputAutomationData.jinit_0 this)
    this))

(defun InputAutomationData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "InputAutomationData" "org.allbinary.input.automation")

