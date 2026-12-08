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

(defclass ProfileActionScriptInputFactory (JObject)
  ())

    
(defun ProfileActionScriptInputFactory.jnew_0 ()
  (let ((this (make-instance 'ProfileActionScriptInputFactory)))
    (ProfileActionScriptInputFactory.jinit_0 this)
    this))

(defun ProfileActionScriptInputFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ProfileActionScriptInputFactory.jm_getInstance_1 (l_node)
  (let (l_profileActionScriptInputInterface)
    (cl-block jreturn
        (setf l_profileActionScriptInputInterface nil)
        (if (not (null (DomSearchHelper.jm_getNodeNoThrow_2 (KeyboardActionScriptInputData.jstatic_NAME) (jm_getChildNodes_0 l_node))))
            (progn
            (setf l_profileActionScriptInputInterface (KeyboardActionScriptInput.jnew_1 l_node)))
            (if (not (null (DomSearchHelper.jm_getNodeNoThrow_2 (MouseActionScriptInputData.jstatic_NAME) (jm_getChildNodes_0 l_node))))
            (progn
            (setf l_profileActionScriptInputInterface (MouseActionScriptInput.jnew_1 l_node)))
            (progn
            (JR.throw (JR.newException "Exception" "No Such ActionScript Input")))))
        (cl-return-from jreturn l_profileActionScriptInputInterface))))


(JR.classPackage "ProfileActionScriptInputFactory" "org.allbinary.input.automation.actions.script.condition.processors.input")

