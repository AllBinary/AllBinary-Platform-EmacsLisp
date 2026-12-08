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

(defclass TimeIntervalActionScriptConditionInterface (JObject)
  ())

(defun TimeIntervalActionScriptConditionInterface.jnew_0 ()
  (let ((this (make-instance 'TimeIntervalActionScriptConditionInterface)))
    (TimeIntervalActionScriptConditionInterface.jinit_0 this)
    this))

(defun TimeIntervalActionScriptConditionInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getTimeDelayHelper_0) (cl-defgeneric jm_getTimeDelayHelper_0 (this)))
(cl-defmethod jm_getTimeDelayHelper_0 ((this TimeIntervalActionScriptConditionInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTimeDelayHelper")))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this TimeIntervalActionScriptConditionInterface))
  (JR.throw (JR.newException "AbstractMethodError" "log")))


(JR.classPackage "TimeIntervalActionScriptConditionInterface" "org.allbinary.input.automation.actions.script.condition")

