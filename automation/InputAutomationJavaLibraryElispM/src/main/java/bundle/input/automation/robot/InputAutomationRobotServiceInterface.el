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
;;;; package bundle.input.automation.robot

(defclass InputAutomationRobotServiceInterface (JObject)
  ())

(JR.registerInterfaces (quote InputAutomationRobotServiceInterface) (quote (OSGIServiceInterface )))

(defun InputAutomationRobotServiceInterface.jnew_0 ()
  (let ((this (make-instance 'InputAutomationRobotServiceInterface)))
    (InputAutomationRobotServiceInterface.jinit_0 this)
    this))

(defun InputAutomationRobotServiceInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInputRobotInterfaceArray_0) (cl-defgeneric jm_getInputRobotInterfaceArray_0 (this)))
(cl-defmethod jm_getInputRobotInterfaceArray_0 ((this InputAutomationRobotServiceInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getInputRobotInterfaceArray")))
(JR.inheritStatics "InputAutomationRobotServiceInterface" "OSGIServiceInterface")


(JR.classPackage "InputAutomationRobotServiceInterface" "bundle.input.automation.robot")

