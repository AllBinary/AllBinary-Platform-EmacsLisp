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

(defclass AnalogControllerConfigurationEventListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote AnalogControllerConfigurationEventListenerInterface) (quote (EventListenerInterface )))

(defun AnalogControllerConfigurationEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'AnalogControllerConfigurationEventListenerInterface)))
    (AnalogControllerConfigurationEventListenerInterface.jinit_0 this)
    this))

(defun AnalogControllerConfigurationEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onAnalogControllerConfigurationEvent_1) (cl-defgeneric jm_onAnalogControllerConfigurationEvent_1 (this p1)))
(cl-defmethod jm_onAnalogControllerConfigurationEvent_1 ((this AnalogControllerConfigurationEventListenerInterface) l_analogControllerConfigurationEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onAnalogControllerConfigurationEvent")))
(JR.inheritStatics "AnalogControllerConfigurationEventListenerInterface" "EventListenerInterface")


(JR.classPackage "AnalogControllerConfigurationEventListenerInterface" "org.allbinary.android.input.motion.event")

