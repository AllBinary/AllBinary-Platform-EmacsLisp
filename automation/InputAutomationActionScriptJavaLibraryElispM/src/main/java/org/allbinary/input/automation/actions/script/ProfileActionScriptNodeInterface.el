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
;;;; package org.allbinary.input.automation.actions.script

(defclass ProfileActionScriptNodeInterface (JObject)
  ())

(JR.registerInterfaces (quote ProfileActionScriptNodeInterface) (quote (DomNodeInterface MutableTreeNode )))

(defun ProfileActionScriptNodeInterface.jnew_0 ()
  (let ((this (make-instance 'ProfileActionScriptNodeInterface)))
    (ProfileActionScriptNodeInterface.jinit_0 this)
    this))

(defun ProfileActionScriptNodeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_addCondition_1) (cl-defgeneric jm_addCondition_1 (this p1)))
(cl-defmethod jm_addCondition_1 ((this ProfileActionScriptNodeInterface) l_profileActionConditionInterface)
  (JR.throw (JR.newException "AbstractMethodError" "addCondition")))

    
(unless (fboundp 'jm_removeCondition_1) (cl-defgeneric jm_removeCondition_1 (this p1)))
(cl-defmethod jm_removeCondition_1 ((this ProfileActionScriptNodeInterface) l_profileActionConditionInterface)
  (JR.throw (JR.newException "AbstractMethodError" "removeCondition")))
(JR.inheritStatics "ProfileActionScriptNodeInterface" "DomNodeInterface")
(JR.inheritStatics "ProfileActionScriptNodeInterface" "MutableTreeNode")


(JR.classPackage "ProfileActionScriptNodeInterface" "org.allbinary.input.automation.actions.script")

