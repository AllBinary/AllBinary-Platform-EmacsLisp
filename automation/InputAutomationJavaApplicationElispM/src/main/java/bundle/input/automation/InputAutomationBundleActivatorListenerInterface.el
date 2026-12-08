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
;;;; package bundle.input.automation

(defclass InputAutomationBundleActivatorListenerInterface (JObject)
  ())

(defun InputAutomationBundleActivatorListenerInterface.jnew_0 ()
  (let ((this (make-instance 'InputAutomationBundleActivatorListenerInterface)))
    (InputAutomationBundleActivatorListenerInterface.jinit_0 this)
    this))

(defun InputAutomationBundleActivatorListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_registerAsService_0) (cl-defgeneric jm_registerAsService_0 (this)))
(cl-defmethod jm_registerAsService_0 ((this InputAutomationBundleActivatorListenerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "registerAsService")))

    
(unless (fboundp 'jm_useServices_0) (cl-defgeneric jm_useServices_0 (this)))
(cl-defmethod jm_useServices_0 ((this InputAutomationBundleActivatorListenerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "useServices")))


(JR.classPackage "InputAutomationBundleActivatorListenerInterface" "bundle.input.automation")

