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
;;;; package org.allbinary.input.automation.actions.script.condition

(defclass ProfileActionScriptConditionInterface (JObject)
  ())

(JR.registerInterfaces (quote ProfileActionScriptConditionInterface) (quote (ProfileActionScriptNodeInterface CustomTreeNodeInterface ProfileActionScriptItemInterface )))

(defun ProfileActionScriptConditionInterface.jnew_0 ()
  (let ((this (make-instance 'ProfileActionScriptConditionInterface)))
    (ProfileActionScriptConditionInterface.jinit_0 this)
    this))

(defun ProfileActionScriptConditionInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_addProcessor_1) (cl-defgeneric jm_addProcessor_1 (this p1)))
(cl-defmethod jm_addProcessor_1 ((this ProfileActionScriptConditionInterface) l_profileActionProcessorInterface)
  (JR.throw (JR.newException "AbstractMethodError" "addProcessor")))

    
(unless (fboundp 'jm_removeProcessor_1) (cl-defgeneric jm_removeProcessor_1 (this p1)))
(cl-defmethod jm_removeProcessor_1 ((this ProfileActionScriptConditionInterface) l_profileActionProcessorInterface)
  (JR.throw (JR.newException "AbstractMethodError" "removeProcessor")))

    
(unless (fboundp 'jm_shouldProcess_1) (cl-defgeneric jm_shouldProcess_1 (this p1)))
(cl-defmethod jm_shouldProcess_1 ((this ProfileActionScriptConditionInterface) l_frame)
  (JR.throw (JR.newException "AbstractMethodError" "shouldProcess")))
(JR.inheritStatics "ProfileActionScriptConditionInterface" "ProfileActionScriptNodeInterface")
(JR.inheritStatics "ProfileActionScriptConditionInterface" "CustomTreeNodeInterface")
(JR.inheritStatics "ProfileActionScriptConditionInterface" "ProfileActionScriptItemInterface")


(JR.classPackage "ProfileActionScriptConditionInterface" "org.allbinary.input.automation.actions.script.condition")

