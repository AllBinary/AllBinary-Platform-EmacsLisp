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

(defclass InputAutomationConfigurationModuleChangeEvent (JObject)
  ((f_inputAutomationModuleConfiguration :initform nil)))

    
(defun InputAutomationConfigurationModuleChangeEvent.jnew_1 (l_inputAutomationModuleConfiguration)
  (let ((this (make-instance 'InputAutomationConfigurationModuleChangeEvent)))
    (InputAutomationConfigurationModuleChangeEvent.jinit_1 this l_inputAutomationModuleConfiguration)
    this))

(defun InputAutomationConfigurationModuleChangeEvent.jinit_1 (this l_inputAutomationModuleConfiguration)
    
  (let ()
    (cl-block jreturn
        (jm_setInputAutomationModuleConfiguration_1 this l_inputAutomationModuleConfiguration)))
  this)

    
(unless (fboundp 'jm_getInputAutomationModuleConfiguration_0) (cl-defgeneric jm_getInputAutomationModuleConfiguration_0 (this)))
(cl-defmethod jm_getInputAutomationModuleConfiguration_0 ((this InputAutomationConfigurationModuleChangeEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inputAutomationModuleConfiguration)))))

    
(unless (fboundp 'jm_setInputAutomationModuleConfiguration_1) (cl-defgeneric jm_setInputAutomationModuleConfiguration_1 (this p1)))
(cl-defmethod jm_setInputAutomationModuleConfiguration_1 ((this InputAutomationConfigurationModuleChangeEvent) l_inputAutomationModuleConfiguration)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputAutomationModuleConfiguration) l_inputAutomationModuleConfiguration))))


(JR.classPackage "InputAutomationConfigurationModuleChangeEvent" "org.allbinary.input.automation.configuration")

