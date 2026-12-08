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
;;;; package org.allbinary.business.user.modules.admin.configuration

(defclass AdminConfigurationData (JObject)
  ())

(defvar AdminConfigurationData.jcell_CONTEXTNAME :jnone)
(defun AdminConfigurationData.jstatic_CONTEXTNAME ()
  (when (eq AdminConfigurationData.jcell_CONTEXTNAME :jnone) (setq AdminConfigurationData.jcell_CONTEXTNAME nil) (setq AdminConfigurationData.jcell_CONTEXTNAME "Admin"))
  AdminConfigurationData.jcell_CONTEXTNAME)
(defun AdminConfigurationData.jset_CONTEXTNAME (value) (setq AdminConfigurationData.jcell_CONTEXTNAME value))
(gv-define-simple-setter AdminConfigurationData.jstatic_CONTEXTNAME AdminConfigurationData.jset_CONTEXTNAME)

(defun AdminConfigurationData.jnew_0 ()
  (let ((this (make-instance 'AdminConfigurationData)))
    (AdminConfigurationData.jinit_0 this)
    this))

(defun AdminConfigurationData.jinit_0 (this)
  this)


(JR.classPackage "AdminConfigurationData" "org.allbinary.business.user.modules.admin.configuration")

