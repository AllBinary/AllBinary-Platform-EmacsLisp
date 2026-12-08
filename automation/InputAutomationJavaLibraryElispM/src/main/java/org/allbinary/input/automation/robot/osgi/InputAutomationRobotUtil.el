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

(defclass InputAutomationRobotUtil (JObject)
  ())

    
(defun InputAutomationRobotUtil.jnew_0 ()
  (let ((this (make-instance 'InputAutomationRobotUtil)))
    (InputAutomationRobotUtil.jinit_0 this)
    this))

(defun InputAutomationRobotUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun InputAutomationRobotUtil.jm_getChangeEvent_1 (l_inputRobotInterface)
  (let (l_inputAutomationRobotInterfaceWrapper l_inputAutomationRobotChangeEvent)
    (cl-block jreturn
        (setf l_inputAutomationRobotInterfaceWrapper (InputAutomationRobotInterfaceWrapper.jnew_1 l_inputRobotInterface))
        (setf l_inputAutomationRobotChangeEvent (InputAutomationRobotChangeEvent.jnew_1 l_inputAutomationRobotInterfaceWrapper))
        (cl-return-from jreturn l_inputAutomationRobotChangeEvent))))


(JR.classPackage "InputAutomationRobotUtil" "org.allbinary.input.automation.robot.osgi")

