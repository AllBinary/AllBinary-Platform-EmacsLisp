;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.logic.system.security.licensing

(defclass InputAutomationClientInformationFactory (JObject)
  ())

(defvar InputAutomationClientInformationFactory.jcell_instance :jnone)
(defun InputAutomationClientInformationFactory.jstatic_instance ()
  (when (eq InputAutomationClientInformationFactory.jcell_instance :jnone) (setq InputAutomationClientInformationFactory.jcell_instance nil) (setq InputAutomationClientInformationFactory.jcell_instance (InputAutomationClientInformation.jnew_0)))
  InputAutomationClientInformationFactory.jcell_instance)
(defun InputAutomationClientInformationFactory.jset_instance (value) (setq InputAutomationClientInformationFactory.jcell_instance value))
(gv-define-simple-setter InputAutomationClientInformationFactory.jstatic_instance InputAutomationClientInformationFactory.jset_instance)

(defun InputAutomationClientInformationFactory.jnew_0 ()
  (let ((this (make-instance 'InputAutomationClientInformationFactory)))
    (InputAutomationClientInformationFactory.jinit_0 this)
    this))

(defun InputAutomationClientInformationFactory.jinit_0 (this)
  this)

    
(defun InputAutomationClientInformationFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InputAutomationClientInformationFactory.jstatic_instance)))))


(JR.classPackage "InputAutomationClientInformationFactory" "org.allbinary.logic.system.security.licensing")

