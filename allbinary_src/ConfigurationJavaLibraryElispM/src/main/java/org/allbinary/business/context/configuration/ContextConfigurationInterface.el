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
;;;; package org.allbinary.business.context.configuration

(defclass ContextConfigurationInterface (JObject)
  ())

(defun ContextConfigurationInterface.jnew_0 ()
  (let ((this (make-instance 'ContextConfigurationInterface)))
    (ContextConfigurationInterface.jinit_0 this)
    this))

(defun ContextConfigurationInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getEmailServerConfigurationInterface_0) (cl-defgeneric jm_getEmailServerConfigurationInterface_0 (this)))
(cl-defmethod jm_getEmailServerConfigurationInterface_0 ((this ContextConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getEmailServerConfigurationInterface")))

    
(unless (fboundp 'jm_setEmailServerConfigurationInterface_1) (cl-defgeneric jm_setEmailServerConfigurationInterface_1 (this p1)))
(cl-defmethod jm_setEmailServerConfigurationInterface_1 ((this ContextConfigurationInterface) l_emailServerConfigurationInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setEmailServerConfigurationInterface")))


(JR.classPackage "ContextConfigurationInterface" "org.allbinary.business.context.configuration")

