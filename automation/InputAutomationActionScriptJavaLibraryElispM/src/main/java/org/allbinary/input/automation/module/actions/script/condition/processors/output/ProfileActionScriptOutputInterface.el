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
;;;; package org.allbinary.input.automation.module.actions.script.condition.processors.output

(defclass ProfileActionScriptOutputInterface (JObject)
  ())

(JR.registerInterfaces (quote ProfileActionScriptOutputInterface) (quote (ProfileActionScriptProcessorInterface )))

(defun ProfileActionScriptOutputInterface.jnew_0 ()
  (let ((this (make-instance 'ProfileActionScriptOutputInterface)))
    (ProfileActionScriptOutputInterface.jinit_0 this)
    this))

(defun ProfileActionScriptOutputInterface.jinit_0 (this)
  this)
(JR.inheritStatics "ProfileActionScriptOutputInterface" "ProfileActionScriptProcessorInterface")


(JR.classPackage "ProfileActionScriptOutputInterface" "org.allbinary.input.automation.module.actions.script.condition.processors.output")

