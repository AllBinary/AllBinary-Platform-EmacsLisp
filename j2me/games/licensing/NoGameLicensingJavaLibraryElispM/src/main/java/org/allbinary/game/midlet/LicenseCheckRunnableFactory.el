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

(defclass LicenseCheckRunnableFactory (JObject)
  ())

(defun LicenseCheckRunnableFactory.jnew_0 ()
  (let ((this (make-instance 'LicenseCheckRunnableFactory)))
    (LicenseCheckRunnableFactory.jinit_0 this)
    this))

(defun LicenseCheckRunnableFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this LicenseCheckRunnableFactory) l_specialDemoGameMidlet)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullABRunnable.jm_getInstance_0)))))


(JR.classPackage "LicenseCheckRunnableFactory" "org.allbinary.game.midlet")

