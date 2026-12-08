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
;;;; package org.allbinary.input.automation.configuration

(defclass InputAutomationConfigurationUtil (JObject)
  ())

    
(defun InputAutomationConfigurationUtil.jnew_0 ()
  (let ((this (make-instance 'InputAutomationConfigurationUtil)))
    (InputAutomationConfigurationUtil.jinit_0 this)
    this))

(defun InputAutomationConfigurationUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun InputAutomationConfigurationUtil.jm_getChangeEvent_1 (l_inputAutomationModuleInterface)
  (let (l_inputAutomationModuleConfiguration l_inputAutomationConfigurationModuleChangeEvent)
    (cl-block jreturn
        (setf l_inputAutomationModuleConfiguration (InputAutomationModuleConfiguration.jnew_1 l_inputAutomationModuleInterface))
        (setf l_inputAutomationConfigurationModuleChangeEvent (InputAutomationConfigurationModuleChangeEvent.jnew_1 l_inputAutomationModuleConfiguration))
        (cl-return-from jreturn l_inputAutomationConfigurationModuleChangeEvent))))


(JR.classPackage "InputAutomationConfigurationUtil" "org.allbinary.input.automation.configuration")

