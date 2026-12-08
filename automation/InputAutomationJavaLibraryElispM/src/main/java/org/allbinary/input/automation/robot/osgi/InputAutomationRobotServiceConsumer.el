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
;;;; package org.allbinary.input.automation.robot.osgi

(defclass InputAutomationRobotServiceConsumer (InputAutomationServiceConsumer)
  ())

    
(defun InputAutomationRobotServiceConsumer.jnew_1 (l_bundleContext)
  (let ((this (make-instance 'InputAutomationRobotServiceConsumer)))
    (InputAutomationRobotServiceConsumer.jinit_1 this l_bundleContext)
    this))

(defun InputAutomationRobotServiceConsumer.jinit_1 (this l_bundleContext)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "InputAutomationServiceConsumer" 3 this (jm_getName_0 "InputAutomationRobotServiceInterface") l_bundleContext (InputAutomationRobotOSGIServiceVisitor.jnew_0)) nil)))
  this)
(JR.inheritStatics "InputAutomationRobotServiceConsumer" "InputAutomationServiceConsumer")


(JR.classPackage "InputAutomationRobotServiceConsumer" "org.allbinary.input.automation.robot.osgi")

