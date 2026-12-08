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
;;;; package org.allbinary.input.automation.module.generic

(defclass InputAutomationGenericModuleServiceFactory (InputAutomationModuleServiceFactory)
  ((f_logUtil :initform nil)))

(defvar InputAutomationGenericModuleServiceFactory.jcell_inputAutomationGenericModuleServiceFactory :jnone)
(defun InputAutomationGenericModuleServiceFactory.jstatic_inputAutomationGenericModuleServiceFactory ()
  (when (eq InputAutomationGenericModuleServiceFactory.jcell_inputAutomationGenericModuleServiceFactory :jnone) (setq InputAutomationGenericModuleServiceFactory.jcell_inputAutomationGenericModuleServiceFactory nil) (setq InputAutomationGenericModuleServiceFactory.jcell_inputAutomationGenericModuleServiceFactory (InputAutomationGenericModuleServiceFactory.jnew_0)))
  InputAutomationGenericModuleServiceFactory.jcell_inputAutomationGenericModuleServiceFactory)
(defun InputAutomationGenericModuleServiceFactory.jset_inputAutomationGenericModuleServiceFactory (value) (setq InputAutomationGenericModuleServiceFactory.jcell_inputAutomationGenericModuleServiceFactory value))
(gv-define-simple-setter InputAutomationGenericModuleServiceFactory.jstatic_inputAutomationGenericModuleServiceFactory InputAutomationGenericModuleServiceFactory.jset_inputAutomationGenericModuleServiceFactory)

    
(defun InputAutomationGenericModuleServiceFactory.jnew_0 ()
  (let ((this (make-instance 'InputAutomationGenericModuleServiceFactory)))
    (InputAutomationGenericModuleServiceFactory.jinit_0 this)
    this))

(defun InputAutomationGenericModuleServiceFactory.jinit_0 (this)
  (JR.superInit "InputAutomationModuleServiceFactory" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let (l_inputAutomationModuleInterfaceArray)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_inputAutomationModuleInterfaceArray (JR.newArray nil 1))
            (setf (aref l_inputAutomationModuleInterfaceArray 0) (GenericModuleFactory.jnew_0))
            (jm_setInputAutomationModuleInterfaceArray_1 this l_inputAutomationModuleInterfaceArray)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(defun InputAutomationGenericModuleServiceFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InputAutomationGenericModuleServiceFactory.jstatic_inputAutomationGenericModuleServiceFactory)))))
(JR.inheritStatics "InputAutomationGenericModuleServiceFactory" "InputAutomationModuleServiceFactory")


(JR.classPackage "InputAutomationGenericModuleServiceFactory" "org.allbinary.input.automation.module.generic")

