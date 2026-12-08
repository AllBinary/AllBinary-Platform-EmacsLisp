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
;;;; package bundle.input.automation.module.generic

(defclass InputAutomationGenericModuleBundleActivator (InputAutomationModuleBundleActivator)
  ())

    
(defun InputAutomationGenericModuleBundleActivator.jnew_0 ()
  (let ((this (make-instance 'InputAutomationGenericModuleBundleActivator)))
    (InputAutomationGenericModuleBundleActivator.jinit_0 this)
    this))

(defun InputAutomationGenericModuleBundleActivator.jinit_0 (this)
  (JR.superInit "InputAutomationModuleBundleActivator" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this InputAutomationGenericModuleBundleActivator))
  (let (l_inputAutomationGenericModuleServiceFactory)
    (cl-block jreturn
        (setf l_inputAutomationGenericModuleServiceFactory (InputAutomationGenericModuleServiceFactory.jm_getInstance_0))
        (jm_setInputAutomationModuleInterface_1 this (jm_getInputAutomationModuleInterfaceArray_0 l_inputAutomationGenericModuleServiceFactory))
        (jm_setServiceFactory_1 this l_inputAutomationGenericModuleServiceFactory))))
(JR.inheritStatics "InputAutomationGenericModuleBundleActivator" "InputAutomationModuleBundleActivator")


(JR.classPackage "InputAutomationGenericModuleBundleActivator" "bundle.input.automation.module.generic")

