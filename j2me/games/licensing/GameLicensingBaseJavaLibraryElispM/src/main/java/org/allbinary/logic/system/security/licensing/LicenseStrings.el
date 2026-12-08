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

(defclass LicenseStrings (JObject)
  ((f_LOCKED :initform nil)))

(defvar LicenseStrings.jcell_instance :jnone)
(defun LicenseStrings.jstatic_instance ()
  (when (eq LicenseStrings.jcell_instance :jnone) (setq LicenseStrings.jcell_instance nil) (setq LicenseStrings.jcell_instance (LicenseStrings.jnew_0)))
  LicenseStrings.jcell_instance)
(defun LicenseStrings.jset_instance (value) (setq LicenseStrings.jcell_instance value))
(gv-define-simple-setter LicenseStrings.jstatic_instance LicenseStrings.jset_instance)

(defun LicenseStrings.jnew_0 ()
  (let ((this (make-instance 'LicenseStrings)))
    (LicenseStrings.jinit_0 this)
    this))

(defun LicenseStrings.jinit_0 (this)
    (setf (slot-value this 'f_LOCKED) "Demo Locked Feature")
  this)

    
(defun LicenseStrings.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LicenseStrings.jstatic_instance)))))


(JR.classPackage "LicenseStrings" "org.allbinary.logic.system.security.licensing")

