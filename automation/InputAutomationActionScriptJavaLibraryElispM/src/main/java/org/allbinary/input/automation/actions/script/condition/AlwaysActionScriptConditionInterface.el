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

(defclass AlwaysActionScriptConditionInterface (JObject)
  ())

(defun AlwaysActionScriptConditionInterface.jnew_0 ()
  (let ((this (make-instance 'AlwaysActionScriptConditionInterface)))
    (AlwaysActionScriptConditionInterface.jinit_0 this)
    this))

(defun AlwaysActionScriptConditionInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setIsOn_1) (cl-defgeneric jm_setIsOn_1 (this p1)))
(cl-defmethod jm_setIsOn_1 ((this AlwaysActionScriptConditionInterface) l_isOn)
  (JR.throw (JR.newException "AbstractMethodError" "setIsOn")))

    
(unless (fboundp 'jm_isIsOn_0) (cl-defgeneric jm_isIsOn_0 (this)))
(cl-defmethod jm_isIsOn_0 ((this AlwaysActionScriptConditionInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isIsOn")))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this AlwaysActionScriptConditionInterface))
  (JR.throw (JR.newException "AbstractMethodError" "log")))


(JR.classPackage "AlwaysActionScriptConditionInterface" "org.allbinary.input.automation.actions.script.condition")

