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
;;;; package org.allbinary.input.automation.module.osgi

(defclass InputAutomationModuleServiceFactory (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_inputAutomationModuleInterfaceArray :initform nil)))

(JR.registerInterfaces (quote InputAutomationModuleServiceFactory) (quote (ServiceFactory )))

    
(defun InputAutomationModuleServiceFactory.jnew_0 ()
  (let ((this (make-instance 'InputAutomationModuleServiceFactory)))
    (InputAutomationModuleServiceFactory.jinit_0 this)
    this))

(defun InputAutomationModuleServiceFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getService_2) (cl-defgeneric jm_getService_2 (this p1 p2)))
(cl-defmethod jm_getService_2 ((this InputAutomationModuleServiceFactory) l_bundle l_registration)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "getService")
        (cl-return-from jreturn (InputAutomationModuleService.jnew_1 (jm_getInputAutomationModuleInterfaceArray_0 this))))))

    
(unless (fboundp 'jm_ungetService_3) (cl-defgeneric jm_ungetService_3 (this p1 p2 p3)))
(cl-defmethod jm_ungetService_3 ((this InputAutomationModuleServiceFactory) l_bundle l_registration l_service)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getInputAutomationModuleInterfaceArray_0) (cl-defgeneric jm_getInputAutomationModuleInterfaceArray_0 (this)))
(cl-defmethod jm_getInputAutomationModuleInterfaceArray_0 ((this InputAutomationModuleServiceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inputAutomationModuleInterfaceArray)))))

    
(unless (fboundp 'jm_setInputAutomationModuleInterfaceArray_1) (cl-defgeneric jm_setInputAutomationModuleInterfaceArray_1 (this p1)))
(cl-defmethod jm_setInputAutomationModuleInterfaceArray_1 ((this InputAutomationModuleServiceFactory) l_inputAutomationModuleInterfaceArray)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputAutomationModuleInterfaceArray) l_inputAutomationModuleInterfaceArray))))
(JR.inheritStatics "InputAutomationModuleServiceFactory" "ServiceFactory")


(JR.classPackage "InputAutomationModuleServiceFactory" "org.allbinary.input.automation.module.osgi")

