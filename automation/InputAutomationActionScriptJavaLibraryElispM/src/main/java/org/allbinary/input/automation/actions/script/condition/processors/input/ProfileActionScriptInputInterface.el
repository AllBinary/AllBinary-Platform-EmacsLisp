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
;;;; package org.allbinary.input.automation.actions.script.condition.processors.input

(defclass ProfileActionScriptInputInterface (JObject)
  ())

(JR.registerInterfaces (quote ProfileActionScriptInputInterface) (quote (ProfileActionScriptProcessorInterface )))

(defun ProfileActionScriptInputInterface.jnew_0 ()
  (let ((this (make-instance 'ProfileActionScriptInputInterface)))
    (ProfileActionScriptInputInterface.jinit_0 this)
    this))

(defun ProfileActionScriptInputInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setInputRobotInterface_1) (cl-defgeneric jm_setInputRobotInterface_1 (this p1)))
(cl-defmethod jm_setInputRobotInterface_1 ((this ProfileActionScriptInputInterface) l_inputRobotInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setInputRobotInterface")))

    
(unless (fboundp 'jm_getInputRobotInterface_0) (cl-defgeneric jm_getInputRobotInterface_0 (this)))
(cl-defmethod jm_getInputRobotInterface_0 ((this ProfileActionScriptInputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getInputRobotInterface")))

    
(unless (fboundp 'jm_getTime_0) (cl-defgeneric jm_getTime_0 (this)))
(cl-defmethod jm_getTime_0 ((this ProfileActionScriptInputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTime")))

    
(unless (fboundp 'jm_setTime_1) (cl-defgeneric jm_setTime_1 (this p1)))
(cl-defmethod jm_setTime_1 ((this ProfileActionScriptInputInterface) l_time)
  (JR.throw (JR.newException "AbstractMethodError" "setTime")))
(JR.inheritStatics "ProfileActionScriptInputInterface" "ProfileActionScriptProcessorInterface")


(JR.classPackage "ProfileActionScriptInputInterface" "org.allbinary.input.automation.actions.script.condition.processors.input")

