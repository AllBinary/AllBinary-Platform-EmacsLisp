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
;;;; package bundle.input.automation.module

(defclass InputAutomationModuleServiceInterface (JObject)
  ())

(JR.registerInterfaces (quote InputAutomationModuleServiceInterface) (quote (OSGIServiceInterface )))

(defun InputAutomationModuleServiceInterface.jnew_0 ()
  (let ((this (make-instance 'InputAutomationModuleServiceInterface)))
    (InputAutomationModuleServiceInterface.jinit_0 this)
    this))

(defun InputAutomationModuleServiceInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInputAutomationModuleInterfaceArray_0) (cl-defgeneric jm_getInputAutomationModuleInterfaceArray_0 (this)))
(cl-defmethod jm_getInputAutomationModuleInterfaceArray_0 ((this InputAutomationModuleServiceInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getInputAutomationModuleInterfaceArray")))
(JR.inheritStatics "InputAutomationModuleServiceInterface" "OSGIServiceInterface")


(JR.classPackage "InputAutomationModuleServiceInterface" "bundle.input.automation.module")

