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
;;;; package org.allbinary.logic.system.security.licensing

(defclass ServiceClientInformationInterfaceFactory (JObject)
  ())

(defvar ServiceClientInformationInterfaceFactory.jcell_instance :jnone)
(defun ServiceClientInformationInterfaceFactory.jstatic_instance ()
  (when (eq ServiceClientInformationInterfaceFactory.jcell_instance :jnone) (setq ServiceClientInformationInterfaceFactory.jcell_instance nil) (setq ServiceClientInformationInterfaceFactory.jcell_instance (TestClientInformation.jnew_0)))
  ServiceClientInformationInterfaceFactory.jcell_instance)
(defun ServiceClientInformationInterfaceFactory.jset_instance (value) (setq ServiceClientInformationInterfaceFactory.jcell_instance value))
(gv-define-simple-setter ServiceClientInformationInterfaceFactory.jstatic_instance ServiceClientInformationInterfaceFactory.jset_instance)

(defun ServiceClientInformationInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'ServiceClientInformationInterfaceFactory)))
    (ServiceClientInformationInterfaceFactory.jinit_0 this)
    this))

(defun ServiceClientInformationInterfaceFactory.jinit_0 (this)
  this)

    
(defun ServiceClientInformationInterfaceFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ServiceClientInformationInterfaceFactory.jstatic_instance)))))


(JR.classPackage "ServiceClientInformationInterfaceFactory" "org.allbinary.logic.system.security.licensing")

