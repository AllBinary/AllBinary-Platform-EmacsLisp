;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.game.midlet

(defclass LicensedDemoSetupFactory (JObject)
  ())

(defun LicensedDemoSetupFactory.jnew_0 ()
  (let ((this (make-instance 'LicensedDemoSetupFactory)))
    (LicensedDemoSetupFactory.jinit_0 this)
    this))

(defun LicensedDemoSetupFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this LicensedDemoSetupFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DemoSetup.jnew_0)))))


(JR.classPackage "LicensedDemoSetupFactory" "org.allbinary.game.midlet")

