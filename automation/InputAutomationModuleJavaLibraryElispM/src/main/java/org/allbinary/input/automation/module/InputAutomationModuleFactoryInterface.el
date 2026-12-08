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

(defclass InputAutomationModuleFactoryInterface (JObject)
  ())

(defun InputAutomationModuleFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'InputAutomationModuleFactoryInterface)))
    (InputAutomationModuleFactoryInterface.jinit_0 this)
    this))

(defun InputAutomationModuleFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this InputAutomationModuleFactoryInterface))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getConfigurationJPanel_0) (cl-defgeneric jm_getConfigurationJPanel_0 (this)))
(cl-defmethod jm_getConfigurationJPanel_0 ((this InputAutomationModuleFactoryInterface))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getHelpSet_0) (cl-defgeneric jm_getHelpSet_0 (this)))
(cl-defmethod jm_getHelpSet_0 ((this InputAutomationModuleFactoryInterface))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this InputAutomationModuleFactoryInterface))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))


(JR.classPackage "InputAutomationModuleFactoryInterface" "org.allbinary.input.automation.module")

