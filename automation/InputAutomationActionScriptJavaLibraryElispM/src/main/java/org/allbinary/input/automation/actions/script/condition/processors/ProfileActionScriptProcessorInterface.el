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
;;;; package org.allbinary.input.automation.actions.script.condition.processors

(defclass ProfileActionScriptProcessorInterface (JObject)
  ())

(JR.registerInterfaces (quote ProfileActionScriptProcessorInterface) (quote (CustomTreeNodeInterface DomNodeInterface MutableTreeNode ProfileActionScriptItemInterface )))

(defun ProfileActionScriptProcessorInterface.jnew_0 ()
  (let ((this (make-instance 'ProfileActionScriptProcessorInterface)))
    (ProfileActionScriptProcessorInterface.jinit_0 this)
    this))

(defun ProfileActionScriptProcessorInterface.jinit_0 (this)
  this)
(JR.inheritStatics "ProfileActionScriptProcessorInterface" "CustomTreeNodeInterface")
(JR.inheritStatics "ProfileActionScriptProcessorInterface" "DomNodeInterface")
(JR.inheritStatics "ProfileActionScriptProcessorInterface" "MutableTreeNode")
(JR.inheritStatics "ProfileActionScriptProcessorInterface" "ProfileActionScriptItemInterface")


(JR.classPackage "ProfileActionScriptProcessorInterface" "org.allbinary.input.automation.actions.script.condition.processors")

