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

(defclass InputAutomationRobotService (JObject)
  ((f_inputRobotInterfaceArray :initform nil)))

(JR.registerInterfaces (quote InputAutomationRobotService) (quote (InputAutomationRobotServiceInterface )))

    
(defun InputAutomationRobotService.jnew_1 (l_inputRobotInterfaceArray)
  (let ((this (make-instance 'InputAutomationRobotService)))
    (InputAutomationRobotService.jinit_1 this l_inputRobotInterfaceArray)
    this))

(defun InputAutomationRobotService.jinit_1 (this l_inputRobotInterfaceArray)
    
  (let ()
    (cl-block jreturn
        (jm_setInputRobotInterfaceArray_1 this l_inputRobotInterfaceArray)))
  this)

    
(unless (fboundp 'jm_getInputRobotInterfaceArray_0) (cl-defgeneric jm_getInputRobotInterfaceArray_0 (this)))
(cl-defmethod jm_getInputRobotInterfaceArray_0 ((this InputAutomationRobotService))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inputRobotInterfaceArray)))))

    
(unless (fboundp 'jm_setInputRobotInterfaceArray_1) (cl-defgeneric jm_setInputRobotInterfaceArray_1 (this p1)))
(cl-defmethod jm_setInputRobotInterfaceArray_1 ((this InputAutomationRobotService) l_inputRobotInterfaceArray)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputRobotInterfaceArray) l_inputRobotInterfaceArray))))
(JR.inheritStatics "InputAutomationRobotService" "InputAutomationRobotServiceInterface")


(JR.classPackage "InputAutomationRobotService" "bundle.input.automation.robot")

