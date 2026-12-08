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

(defclass ProfileActionScriptItemInterface (JObject)
  ())

(defun ProfileActionScriptItemInterface.jnew_0 ()
  (let ((this (make-instance 'ProfileActionScriptItemInterface)))
    (ProfileActionScriptItemInterface.jinit_0 this)
    this))

(defun ProfileActionScriptItemInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this ProfileActionScriptItemInterface) l_frame)
  (JR.throw (JR.newException "AbstractMethodError" "process")))


(JR.classPackage "ProfileActionScriptItemInterface" "org.allbinary.input.automation.actions.script")

