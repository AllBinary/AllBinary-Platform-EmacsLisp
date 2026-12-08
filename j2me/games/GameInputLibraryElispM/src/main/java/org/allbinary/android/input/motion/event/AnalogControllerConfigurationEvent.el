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
;;;; package org.allbinary.android.input.motion.event

(defclass AnalogControllerConfigurationEvent (AllBinaryEventObject)
  ())

    
(defun AnalogControllerConfigurationEvent.jnew_1 (l_anyType)
  (let ((this (make-instance 'AnalogControllerConfigurationEvent)))
    (AnalogControllerConfigurationEvent.jinit_1 this l_anyType)
    this))

(defun AnalogControllerConfigurationEvent.jinit_1 (this l_anyType)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_anyType) nil)))
  this)
(JR.inheritStatics "AnalogControllerConfigurationEvent" "AllBinaryEventObject")


(JR.classPackage "AnalogControllerConfigurationEvent" "org.allbinary.android.input.motion.event")

