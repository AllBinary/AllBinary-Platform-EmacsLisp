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

(defclass GenericInputAutomationAction (JObject)
  ())

(JR.registerInterfaces (quote GenericInputAutomationAction) (quote (InputAutomationActionInterface )))

    
(defun GenericInputAutomationAction.jnew_0 ()
  (let ((this (make-instance 'GenericInputAutomationAction)))
    (GenericInputAutomationAction.jinit_0 this)
    this))

(defun GenericInputAutomationAction.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_test_0) (cl-defgeneric jm_test_0 (this)))
(cl-defmethod jm_test_0 ((this GenericInputAutomationAction))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getInputRobotInterfaceArray_0) (cl-defgeneric jm_getInputRobotInterfaceArray_0 (this)))
(cl-defmethod jm_getInputRobotInterfaceArray_0 ((this GenericInputAutomationAction))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "GenericInputAutomationAction" "InputAutomationActionInterface")


(JR.classPackage "GenericInputAutomationAction" "org.allbinary.input.automation.module.generic")

