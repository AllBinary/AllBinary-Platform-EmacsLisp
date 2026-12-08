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

(defclass UserEmailEventsConfigurationData (JObject)
  ())

(defvar UserEmailEventsConfigurationData.jcell_NAME :jnone)
(defun UserEmailEventsConfigurationData.jstatic_NAME ()
  (when (eq UserEmailEventsConfigurationData.jcell_NAME :jnone) (setq UserEmailEventsConfigurationData.jcell_NAME nil) (setq UserEmailEventsConfigurationData.jcell_NAME "EMAIL_EVENTS_CONFIGURATION_NAME"))
  UserEmailEventsConfigurationData.jcell_NAME)
(defun UserEmailEventsConfigurationData.jset_NAME (value) (setq UserEmailEventsConfigurationData.jcell_NAME value))
(gv-define-simple-setter UserEmailEventsConfigurationData.jstatic_NAME UserEmailEventsConfigurationData.jset_NAME)

    
(defun UserEmailEventsConfigurationData.jnew_0 ()
  (let ((this (make-instance 'UserEmailEventsConfigurationData)))
    (UserEmailEventsConfigurationData.jinit_0 this)
    this))

(defun UserEmailEventsConfigurationData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "UserEmailEventsConfigurationData" "org.allbinary.logic.communication.smtp.configuration.user.event")

