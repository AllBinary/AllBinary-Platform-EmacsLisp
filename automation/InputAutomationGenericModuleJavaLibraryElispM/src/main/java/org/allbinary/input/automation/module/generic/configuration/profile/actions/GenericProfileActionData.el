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
;;;; package org.allbinary.input.automation.module.generic.configuration.profile.actions

(defclass GenericProfileActionData (JObject)
  ())

(defvar GenericProfileActionData.jcell_NAME :jnone)
(defun GenericProfileActionData.jstatic_NAME ()
  (when (eq GenericProfileActionData.jcell_NAME :jnone) (setq GenericProfileActionData.jcell_NAME nil) (setq GenericProfileActionData.jcell_NAME "GENERIC_CONFIGURATION_PROFILE_ACTION_NAME"))
  GenericProfileActionData.jcell_NAME)
(defun GenericProfileActionData.jset_NAME (value) (setq GenericProfileActionData.jcell_NAME value))
(gv-define-simple-setter GenericProfileActionData.jstatic_NAME GenericProfileActionData.jset_NAME)

(defvar GenericProfileActionData.jcell_SCRIPT :jnone)
(defun GenericProfileActionData.jstatic_SCRIPT ()
  (when (eq GenericProfileActionData.jcell_SCRIPT :jnone) (setq GenericProfileActionData.jcell_SCRIPT nil) (setq GenericProfileActionData.jcell_SCRIPT "GENERIC_CONFIGURATION_PROFILE_ACTION_SCRIPT"))
  GenericProfileActionData.jcell_SCRIPT)
(defun GenericProfileActionData.jset_SCRIPT (value) (setq GenericProfileActionData.jcell_SCRIPT value))
(gv-define-simple-setter GenericProfileActionData.jstatic_SCRIPT GenericProfileActionData.jset_SCRIPT)

    
(defun GenericProfileActionData.jnew_0 ()
  (let ((this (make-instance 'GenericProfileActionData)))
    (GenericProfileActionData.jinit_0 this)
    this))

(defun GenericProfileActionData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "GenericProfileActionData" "org.allbinary.input.automation.module.generic.configuration.profile.actions")

