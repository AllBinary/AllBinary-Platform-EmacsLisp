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
;;;; package org.allbinary.logic.communication.smtp.configuration.user

(defclass UserEmailConfigurationData (JObject)
  ())

(defvar UserEmailConfigurationData.jcell_NAME :jnone)
(defun UserEmailConfigurationData.jstatic_NAME ()
  (when (eq UserEmailConfigurationData.jcell_NAME :jnone) (setq UserEmailConfigurationData.jcell_NAME nil) (setq UserEmailConfigurationData.jcell_NAME "USER_EMAIL_CONFIGURATION_NAME"))
  UserEmailConfigurationData.jcell_NAME)
(defun UserEmailConfigurationData.jset_NAME (value) (setq UserEmailConfigurationData.jcell_NAME value))
(gv-define-simple-setter UserEmailConfigurationData.jstatic_NAME UserEmailConfigurationData.jset_NAME)

    
(defun UserEmailConfigurationData.jnew_0 ()
  (let ((this (make-instance 'UserEmailConfigurationData)))
    (UserEmailConfigurationData.jinit_0 this)
    this))

(defun UserEmailConfigurationData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "UserEmailConfigurationData" "org.allbinary.logic.communication.smtp.configuration.user")

