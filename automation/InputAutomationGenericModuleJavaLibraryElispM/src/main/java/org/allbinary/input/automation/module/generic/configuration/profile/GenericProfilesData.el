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
;;;; package org.allbinary.input.automation.module.generic.configuration.profile

(defclass GenericProfilesData (JObject)
  ())

(defvar GenericProfilesData.jcell_NAME :jnone)
(defun GenericProfilesData.jstatic_NAME ()
  (when (eq GenericProfilesData.jcell_NAME :jnone) (setq GenericProfilesData.jcell_NAME nil) (setq GenericProfilesData.jcell_NAME "GENERIC_PROFILES_NAME"))
  GenericProfilesData.jcell_NAME)
(defun GenericProfilesData.jset_NAME (value) (setq GenericProfilesData.jcell_NAME value))
(gv-define-simple-setter GenericProfilesData.jstatic_NAME GenericProfilesData.jset_NAME)

    
(defun GenericProfilesData.jnew_0 ()
  (let ((this (make-instance 'GenericProfilesData)))
    (GenericProfilesData.jinit_0 this)
    this))

(defun GenericProfilesData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "GenericProfilesData" "org.allbinary.input.automation.module.generic.configuration.profile")

