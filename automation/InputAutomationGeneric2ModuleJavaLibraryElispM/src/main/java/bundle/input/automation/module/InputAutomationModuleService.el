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

(defclass InputAutomationModuleService (JObject)
  ((f_inputAutomationModuleInterfaceArray :initform nil)))

(JR.registerInterfaces (quote InputAutomationModuleService) (quote (InputAutomationModuleServiceInterface )))

    
(defun InputAutomationModuleService.jnew_1 (l_inputAutomationModuleInterfaceArray)
  (let ((this (make-instance 'InputAutomationModuleService)))
    (InputAutomationModuleService.jinit_1 this l_inputAutomationModuleInterfaceArray)
    this))

(defun InputAutomationModuleService.jinit_1 (this l_inputAutomationModuleInterfaceArray)
    
  (let ()
    (cl-block jreturn
        (jm_setInputAutomationModuleInterfaceArray_1 this l_inputAutomationModuleInterfaceArray)))
  this)

    
(unless (fboundp 'jm_getInputAutomationModuleInterfaceArray_0) (cl-defgeneric jm_getInputAutomationModuleInterfaceArray_0 (this)))
(cl-defmethod jm_getInputAutomationModuleInterfaceArray_0 ((this InputAutomationModuleService))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inputAutomationModuleInterfaceArray)))))

    
(unless (fboundp 'jm_setInputAutomationModuleInterfaceArray_1) (cl-defgeneric jm_setInputAutomationModuleInterfaceArray_1 (this p1)))
(cl-defmethod jm_setInputAutomationModuleInterfaceArray_1 ((this InputAutomationModuleService) l_inputAutomationModuleInterfaceArray)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputAutomationModuleInterfaceArray) l_inputAutomationModuleInterfaceArray))))
(JR.inheritStatics "InputAutomationModuleService" "InputAutomationModuleServiceInterface")


(JR.classPackage "InputAutomationModuleService" "bundle.input.automation.module")

