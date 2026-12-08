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
;;;; package org.allbinary.logic.communication.smtp.configuration.user.event

(defclass UserEmailEventConfigurationData (JObject)
  ())

(defvar UserEmailEventConfigurationData.jcell_NAME :jnone)
(defun UserEmailEventConfigurationData.jstatic_NAME ()
  (when (eq UserEmailEventConfigurationData.jcell_NAME :jnone) (setq UserEmailEventConfigurationData.jcell_NAME nil) (setq UserEmailEventConfigurationData.jcell_NAME "EMAIL_EVENT_CONFIGURATION_NAME"))
  UserEmailEventConfigurationData.jcell_NAME)
(defun UserEmailEventConfigurationData.jset_NAME (value) (setq UserEmailEventConfigurationData.jcell_NAME value))
(gv-define-simple-setter UserEmailEventConfigurationData.jstatic_NAME UserEmailEventConfigurationData.jset_NAME)

(defvar UserEmailEventConfigurationData.jcell_LISTENER_CLASSPATH :jnone)
(defun UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH ()
  (when (eq UserEmailEventConfigurationData.jcell_LISTENER_CLASSPATH :jnone) (setq UserEmailEventConfigurationData.jcell_LISTENER_CLASSPATH nil) (setq UserEmailEventConfigurationData.jcell_LISTENER_CLASSPATH "EMAIL_EVENT_CONFIGURATION_LISTENER_CLASSPATH"))
  UserEmailEventConfigurationData.jcell_LISTENER_CLASSPATH)
(defun UserEmailEventConfigurationData.jset_LISTENER_CLASSPATH (value) (setq UserEmailEventConfigurationData.jcell_LISTENER_CLASSPATH value))
(gv-define-simple-setter UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH UserEmailEventConfigurationData.jset_LISTENER_CLASSPATH)

    
(defun UserEmailEventConfigurationData.jnew_0 ()
  (let ((this (make-instance 'UserEmailEventConfigurationData)))
    (UserEmailEventConfigurationData.jinit_0 this)
    this))

(defun UserEmailEventConfigurationData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "UserEmailEventConfigurationData" "org.allbinary.logic.communication.smtp.configuration.user.event")

