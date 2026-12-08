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

(defclass InputAutomationRobotInterfaceWrapper (JObject)
  ((f_inputRobotInterface :initform nil)))

    
(defun InputAutomationRobotInterfaceWrapper.jnew_1 (l_inputRobotInterface)
  (let ((this (make-instance 'InputAutomationRobotInterfaceWrapper)))
    (InputAutomationRobotInterfaceWrapper.jinit_1 this l_inputRobotInterface)
    this))

(defun InputAutomationRobotInterfaceWrapper.jinit_1 (this l_inputRobotInterface)
    
  (let ()
    (cl-block jreturn
        (jm_setInputRobotInterface_1 this l_inputRobotInterface)))
  this)

    
(unless (fboundp 'jm_getInputRobotInterface_0) (cl-defgeneric jm_getInputRobotInterface_0 (this)))
(cl-defmethod jm_getInputRobotInterface_0 ((this InputAutomationRobotInterfaceWrapper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inputRobotInterface)))))

    
(unless (fboundp 'jm_setInputRobotInterface_1) (cl-defgeneric jm_setInputRobotInterface_1 (this p1)))
(cl-defmethod jm_setInputRobotInterface_1 ((this InputAutomationRobotInterfaceWrapper) l_inputRobotInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputRobotInterface) l_inputRobotInterface))))


(JR.classPackage "InputAutomationRobotInterfaceWrapper" "org.allbinary.input.automation.robot.osgi")

