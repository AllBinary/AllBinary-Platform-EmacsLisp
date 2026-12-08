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

(defclass GenericProfileActionsData (JObject)
  ())

(defvar GenericProfileActionsData.jcell_NAME :jnone)
(defun GenericProfileActionsData.jstatic_NAME ()
  (when (eq GenericProfileActionsData.jcell_NAME :jnone) (setq GenericProfileActionsData.jcell_NAME nil) (setq GenericProfileActionsData.jcell_NAME "GENERIC_CONFIGURATION_PROFILE_ACTIONS_NAME"))
  GenericProfileActionsData.jcell_NAME)
(defun GenericProfileActionsData.jset_NAME (value) (setq GenericProfileActionsData.jcell_NAME value))
(gv-define-simple-setter GenericProfileActionsData.jstatic_NAME GenericProfileActionsData.jset_NAME)

    
(defun GenericProfileActionsData.jnew_0 ()
  (let ((this (make-instance 'GenericProfileActionsData)))
    (GenericProfileActionsData.jinit_0 this)
    this))

(defun GenericProfileActionsData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "GenericProfileActionsData" "org.allbinary.input.automation.module.generic.configuration.profile.actions")

