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
;;;; package org.allbinary.business.context.configuration

(defclass ContextConfigurationData (JObject)
  ((f_NAME :initform nil)
   (f_UNCRYPTED_EXTENSION :initform nil)
   (f_ENCRYPTED_EXTENSION :initform nil)))

(defvar ContextConfigurationData.jcell_instance :jnone)
(defun ContextConfigurationData.jstatic_instance ()
  (when (eq ContextConfigurationData.jcell_instance :jnone) (setq ContextConfigurationData.jcell_instance nil) (setq ContextConfigurationData.jcell_instance (ContextConfigurationData.jnew_0)))
  ContextConfigurationData.jcell_instance)
(defun ContextConfigurationData.jset_instance (value) (setq ContextConfigurationData.jcell_instance value))
(gv-define-simple-setter ContextConfigurationData.jstatic_instance ContextConfigurationData.jset_instance)

    
(defun ContextConfigurationData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ContextConfigurationData.jstatic_instance)))))

    
(defun ContextConfigurationData.jnew_0 ()
  (let ((this (make-instance 'ContextConfigurationData)))
    (ContextConfigurationData.jinit_0 this)
    this))

(defun ContextConfigurationData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "CONTEXT_CONFIGURATION_NAME")
    (setf (slot-value this 'f_UNCRYPTED_EXTENSION) (slot-value (CommonDataFileStrings.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION))
    (setf (slot-value this 'f_ENCRYPTED_EXTENSION) (slot-value (CommonDataFileStrings.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION))
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "ContextConfigurationData" "org.allbinary.business.context.configuration")

