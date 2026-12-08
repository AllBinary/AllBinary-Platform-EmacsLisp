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

(defclass ProfileActionScriptOutputFactory (JObject)
  ())

    
(defun ProfileActionScriptOutputFactory.jnew_0 ()
  (let ((this (make-instance 'ProfileActionScriptOutputFactory)))
    (ProfileActionScriptOutputFactory.jinit_0 this)
    this))

(defun ProfileActionScriptOutputFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ProfileActionScriptOutputFactory.jm_getInstance_1 (l_node)
  (let (l_profileActionScriptOutputInterface)
    (cl-block jreturn
        (setf l_profileActionScriptOutputInterface nil)
        (if (not (null (DomSearchHelper.jm_getNodeNoThrow_2 (ImageActionScriptOutputData.jstatic_NAME) (jm_getChildNodes_0 l_node))))
            (progn
            (setf l_profileActionScriptOutputInterface (ImageActionScriptOutput.jnew_1 l_node)))
            (progn
            (JR.throw (JR.newException "Exception" "No Such ActionScript Output"))))
        (cl-return-from jreturn l_profileActionScriptOutputInterface))))


(JR.classPackage "ProfileActionScriptOutputFactory" "org.allbinary.input.automation.module.actions.script.condition.processors.output")

