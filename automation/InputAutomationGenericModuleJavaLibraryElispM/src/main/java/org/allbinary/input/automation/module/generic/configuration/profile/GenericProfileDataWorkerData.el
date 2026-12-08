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

(defclass GenericProfileDataWorkerData (JObject)
  ())

(defvar GenericProfileDataWorkerData.jcell_NAME :jnone)
(defun GenericProfileDataWorkerData.jstatic_NAME ()
  (when (eq GenericProfileDataWorkerData.jcell_NAME :jnone) (setq GenericProfileDataWorkerData.jcell_NAME nil) (setq GenericProfileDataWorkerData.jcell_NAME "GENERIC_PROFILE_DATA_WORKER_NAME"))
  GenericProfileDataWorkerData.jcell_NAME)
(defun GenericProfileDataWorkerData.jset_NAME (value) (setq GenericProfileDataWorkerData.jcell_NAME value))
(gv-define-simple-setter GenericProfileDataWorkerData.jstatic_NAME GenericProfileDataWorkerData.jset_NAME)

    
(defun GenericProfileDataWorkerData.jnew_0 ()
  (let ((this (make-instance 'GenericProfileDataWorkerData)))
    (GenericProfileDataWorkerData.jinit_0 this)
    this))

(defun GenericProfileDataWorkerData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "GenericProfileDataWorkerData" "org.allbinary.input.automation.module.generic.configuration.profile")

