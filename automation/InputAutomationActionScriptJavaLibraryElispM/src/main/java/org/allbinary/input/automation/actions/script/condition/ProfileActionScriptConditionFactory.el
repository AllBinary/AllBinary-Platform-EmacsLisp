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

(defclass ProfileActionScriptConditionFactory (JObject)
  ())

    
(defun ProfileActionScriptConditionFactory.jnew_0 ()
  (let ((this (make-instance 'ProfileActionScriptConditionFactory)))
    (ProfileActionScriptConditionFactory.jinit_0 this)
    this))

(defun ProfileActionScriptConditionFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ProfileActionScriptConditionFactory.jm_getInstance_1 (l_node)
  (let (l_profileActionScriptConditionInterface)
    (cl-block jreturn
        (setf l_profileActionScriptConditionInterface nil)
        (if (not (null (DomSearchHelper.jm_getNodeNoThrow_2 (ColorAtActionScriptConditionData.jstatic_NAME) (jm_getChildNodes_0 l_node))))
            (progn
            (setf l_profileActionScriptConditionInterface (ColorAtActionScriptCondition.jnew_1 l_node)))
            (if (not (null (DomSearchHelper.jm_getNodeNoThrow_2 (TimeIntervalActionScriptConditionData.jstatic_NAME) (jm_getChildNodes_0 l_node))))
            (progn
            (setf l_profileActionScriptConditionInterface (TimeIntervalActionScriptCondition.jnew_1 l_node)))
            (if (not (null (DomSearchHelper.jm_getNodeNoThrow_2 (AlwaysActionScriptConditionData.jstatic_NAME) (jm_getChildNodes_0 l_node))))
            (progn
            (setf l_profileActionScriptConditionInterface (AlwaysActionScriptCondition.jnew_1 l_node))))))
        (cl-return-from jreturn l_profileActionScriptConditionInterface))))


(JR.classPackage "ProfileActionScriptConditionFactory" "org.allbinary.input.automation.actions.script.condition")

