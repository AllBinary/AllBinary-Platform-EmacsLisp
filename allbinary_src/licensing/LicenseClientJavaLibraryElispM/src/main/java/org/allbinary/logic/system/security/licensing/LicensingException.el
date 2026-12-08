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

(defclass LicensingException (Exception)
  ())

(defvar LicensingException.jcell_serialVersionUID :jnone)
(defun LicensingException.jstatic_serialVersionUID ()
  (when (eq LicensingException.jcell_serialVersionUID :jnone) (setq LicensingException.jcell_serialVersionUID 0) (setq LicensingException.jcell_serialVersionUID 1))
  LicensingException.jcell_serialVersionUID)
(defun LicensingException.jset_serialVersionUID (value) (setq LicensingException.jcell_serialVersionUID value))
(gv-define-simple-setter LicensingException.jstatic_serialVersionUID LicensingException.jset_serialVersionUID)

    
(defun LicensingException.jnew_0 ()
  (let ((this (make-instance 'LicensingException)))
    (LicensingException.jinit_0 this)
    this))

(defun LicensingException.jinit_0 (this)
  (JR.superInit "Exception" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun LicensingException.jnew_1 (l_msg)
  (let ((this (make-instance 'LicensingException)))
    (LicensingException.jinit_1 this l_msg)
    this))

(defun LicensingException.jinit_1 (this l_msg)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Exception" 1 this l_msg) nil)))
  this)
(JR.inheritStatics "LicensingException" "Exception")


(JR.classPackage "LicensingException" "org.allbinary.logic.system.security.licensing")

