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

(defclass InputAutomationRobotChangeEvent (JObject)
  ((f_inputAutomationRobotInterfaceWrapper :initform nil)))

    
(defun InputAutomationRobotChangeEvent.jnew_1 (l_inputAutomationRobotInterfaceWrapper)
  (let ((this (make-instance 'InputAutomationRobotChangeEvent)))
    (InputAutomationRobotChangeEvent.jinit_1 this l_inputAutomationRobotInterfaceWrapper)
    this))

(defun InputAutomationRobotChangeEvent.jinit_1 (this l_inputAutomationRobotInterfaceWrapper)
    
  (let ()
    (cl-block jreturn
        (jm_setInputAutomationRobotInterfaceWrapper_1 this l_inputAutomationRobotInterfaceWrapper)))
  this)

    
(unless (fboundp 'jm_getInputAutomationRobotInterfaceWrapper_0) (cl-defgeneric jm_getInputAutomationRobotInterfaceWrapper_0 (this)))
(cl-defmethod jm_getInputAutomationRobotInterfaceWrapper_0 ((this InputAutomationRobotChangeEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inputAutomationRobotInterfaceWrapper)))))

    
(unless (fboundp 'jm_setInputAutomationRobotInterfaceWrapper_1) (cl-defgeneric jm_setInputAutomationRobotInterfaceWrapper_1 (this p1)))
(cl-defmethod jm_setInputAutomationRobotInterfaceWrapper_1 ((this InputAutomationRobotChangeEvent) l_inputAutomationRobotInterfaceWrapper)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputAutomationRobotInterfaceWrapper) l_inputAutomationRobotInterfaceWrapper))))


(JR.classPackage "InputAutomationRobotChangeEvent" "org.allbinary.input.automation.robot.osgi")

