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
;;;; package org.allbinary.business.user.modules.configuration

(defclass UserConfigurationData (JObject)
  ())

(defvar UserConfigurationData.jcell_NAME :jnone)
(defun UserConfigurationData.jstatic_NAME ()
  (when (eq UserConfigurationData.jcell_NAME :jnone) (setq UserConfigurationData.jcell_NAME nil) (setq UserConfigurationData.jcell_NAME "USER_CONFIGURATION_NAME"))
  UserConfigurationData.jcell_NAME)
(defun UserConfigurationData.jset_NAME (value) (setq UserConfigurationData.jcell_NAME value))
(gv-define-simple-setter UserConfigurationData.jstatic_NAME UserConfigurationData.jset_NAME)

(defvar UserConfigurationData.jcell_UNCRYPTED_EXTENSION :jnone)
(defun UserConfigurationData.jstatic_UNCRYPTED_EXTENSION ()
  (when (eq UserConfigurationData.jcell_UNCRYPTED_EXTENSION :jnone) (setq UserConfigurationData.jcell_UNCRYPTED_EXTENSION nil) (setq UserConfigurationData.jcell_UNCRYPTED_EXTENSION (slot-value (CommonDataFileStrings.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION)))
  UserConfigurationData.jcell_UNCRYPTED_EXTENSION)
(defun UserConfigurationData.jset_UNCRYPTED_EXTENSION (value) (setq UserConfigurationData.jcell_UNCRYPTED_EXTENSION value))
(gv-define-simple-setter UserConfigurationData.jstatic_UNCRYPTED_EXTENSION UserConfigurationData.jset_UNCRYPTED_EXTENSION)

(defvar UserConfigurationData.jcell_ENCRYPTED_EXTENSION :jnone)
(defun UserConfigurationData.jstatic_ENCRYPTED_EXTENSION ()
  (when (eq UserConfigurationData.jcell_ENCRYPTED_EXTENSION :jnone) (setq UserConfigurationData.jcell_ENCRYPTED_EXTENSION nil) (setq UserConfigurationData.jcell_ENCRYPTED_EXTENSION (slot-value (CommonDataFileStrings.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION)))
  UserConfigurationData.jcell_ENCRYPTED_EXTENSION)
(defun UserConfigurationData.jset_ENCRYPTED_EXTENSION (value) (setq UserConfigurationData.jcell_ENCRYPTED_EXTENSION value))
(gv-define-simple-setter UserConfigurationData.jstatic_ENCRYPTED_EXTENSION UserConfigurationData.jset_ENCRYPTED_EXTENSION)

    
(defun UserConfigurationData.jnew_0 ()
  (let ((this (make-instance 'UserConfigurationData)))
    (UserConfigurationData.jinit_0 this)
    this))

(defun UserConfigurationData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "UserConfigurationData" "org.allbinary.business.user.modules.configuration")

