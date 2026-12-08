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

(defclass InputAutomationModuleServiceConsumer (InputAutomationServiceConsumer)
  ())

    
(defun InputAutomationModuleServiceConsumer.jnew_1 (l_bundleContext)
  (let ((this (make-instance 'InputAutomationModuleServiceConsumer)))
    (InputAutomationModuleServiceConsumer.jinit_1 this l_bundleContext)
    this))

(defun InputAutomationModuleServiceConsumer.jinit_1 (this l_bundleContext)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "InputAutomationServiceConsumer" 3 this (jm_getName_0 "InputAutomationModuleServiceInterface") l_bundleContext (InputAutomationModuleOSGIServiceVisitor.jnew_0)) nil)))
  this)
(JR.inheritStatics "InputAutomationModuleServiceConsumer" "InputAutomationServiceConsumer")


(JR.classPackage "InputAutomationModuleServiceConsumer" "org.allbinary.input.automation.module.osgi")

