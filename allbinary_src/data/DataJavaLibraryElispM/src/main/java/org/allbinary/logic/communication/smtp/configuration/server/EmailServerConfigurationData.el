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
;;;; package org.allbinary.logic.communication.smtp.configuration.server

(defclass EmailServerConfigurationData (JObject)
  ())

(defvar EmailServerConfigurationData.jcell_NAME :jnone)
(defun EmailServerConfigurationData.jstatic_NAME ()
  (when (eq EmailServerConfigurationData.jcell_NAME :jnone) (setq EmailServerConfigurationData.jcell_NAME nil) (setq EmailServerConfigurationData.jcell_NAME "EMAIL_SERVER_CONFIGURATION_NAME"))
  EmailServerConfigurationData.jcell_NAME)
(defun EmailServerConfigurationData.jset_NAME (value) (setq EmailServerConfigurationData.jcell_NAME value))
(gv-define-simple-setter EmailServerConfigurationData.jstatic_NAME EmailServerConfigurationData.jset_NAME)

(defvar EmailServerConfigurationData.jcell_SERVER :jnone)
(defun EmailServerConfigurationData.jstatic_SERVER ()
  (when (eq EmailServerConfigurationData.jcell_SERVER :jnone) (setq EmailServerConfigurationData.jcell_SERVER nil) (setq EmailServerConfigurationData.jcell_SERVER "EMAIL_SERVER_CONFIGURATION_SERVER"))
  EmailServerConfigurationData.jcell_SERVER)
(defun EmailServerConfigurationData.jset_SERVER (value) (setq EmailServerConfigurationData.jcell_SERVER value))
(gv-define-simple-setter EmailServerConfigurationData.jstatic_SERVER EmailServerConfigurationData.jset_SERVER)

(defvar EmailServerConfigurationData.jcell_ACCOUNT :jnone)
(defun EmailServerConfigurationData.jstatic_ACCOUNT ()
  (when (eq EmailServerConfigurationData.jcell_ACCOUNT :jnone) (setq EmailServerConfigurationData.jcell_ACCOUNT nil) (setq EmailServerConfigurationData.jcell_ACCOUNT "EMAIL_SERVER_CONFIGURATION_ACCOUNT"))
  EmailServerConfigurationData.jcell_ACCOUNT)
(defun EmailServerConfigurationData.jset_ACCOUNT (value) (setq EmailServerConfigurationData.jcell_ACCOUNT value))
(gv-define-simple-setter EmailServerConfigurationData.jstatic_ACCOUNT EmailServerConfigurationData.jset_ACCOUNT)

(defvar EmailServerConfigurationData.jcell_PASSWORD :jnone)
(defun EmailServerConfigurationData.jstatic_PASSWORD ()
  (when (eq EmailServerConfigurationData.jcell_PASSWORD :jnone) (setq EmailServerConfigurationData.jcell_PASSWORD nil) (setq EmailServerConfigurationData.jcell_PASSWORD "EMAIL_SERVER_CONFIGURATION_PASSWORD"))
  EmailServerConfigurationData.jcell_PASSWORD)
(defun EmailServerConfigurationData.jset_PASSWORD (value) (setq EmailServerConfigurationData.jcell_PASSWORD value))
(gv-define-simple-setter EmailServerConfigurationData.jstatic_PASSWORD EmailServerConfigurationData.jset_PASSWORD)

    
(defun EmailServerConfigurationData.jnew_0 ()
  (let ((this (make-instance 'EmailServerConfigurationData)))
    (EmailServerConfigurationData.jinit_0 this)
    this))

(defun EmailServerConfigurationData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "EmailServerConfigurationData" "org.allbinary.logic.communication.smtp.configuration.server")

