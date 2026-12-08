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

(defclass GenericProfileData (JObject)
  ())

(defvar GenericProfileData.jcell_NAME :jnone)
(defun GenericProfileData.jstatic_NAME ()
  (when (eq GenericProfileData.jcell_NAME :jnone) (setq GenericProfileData.jcell_NAME nil) (setq GenericProfileData.jcell_NAME "GENERIC_PROFILE_NAME"))
  GenericProfileData.jcell_NAME)
(defun GenericProfileData.jset_NAME (value) (setq GenericProfileData.jcell_NAME value))
(gv-define-simple-setter GenericProfileData.jstatic_NAME GenericProfileData.jset_NAME)

    
(defun GenericProfileData.jnew_0 ()
  (let ((this (make-instance 'GenericProfileData)))
    (GenericProfileData.jinit_0 this)
    this))

(defun GenericProfileData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "GenericProfileData" "org.allbinary.input.automation.module.generic.configuration.profile")

