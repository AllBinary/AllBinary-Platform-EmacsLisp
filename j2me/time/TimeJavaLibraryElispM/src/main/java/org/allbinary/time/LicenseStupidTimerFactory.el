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
;;;; package org.allbinary.time

(defclass LicenseStupidTimerFactory (JObject)
  ())

(defvar LicenseStupidTimerFactory.jcell_instance :jnone)
(defun LicenseStupidTimerFactory.jstatic_instance ()
  (when (eq LicenseStupidTimerFactory.jcell_instance :jnone) (setq LicenseStupidTimerFactory.jcell_instance nil) (setq LicenseStupidTimerFactory.jcell_instance (StupidTimer.jnew_0)))
  LicenseStupidTimerFactory.jcell_instance)
(defun LicenseStupidTimerFactory.jset_instance (value) (setq LicenseStupidTimerFactory.jcell_instance value))
(gv-define-simple-setter LicenseStupidTimerFactory.jstatic_instance LicenseStupidTimerFactory.jset_instance)

(defun LicenseStupidTimerFactory.jnew_0 ()
  (let ((this (make-instance 'LicenseStupidTimerFactory)))
    (LicenseStupidTimerFactory.jinit_0 this)
    this))

(defun LicenseStupidTimerFactory.jinit_0 (this)
  this)

    
(defun LicenseStupidTimerFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LicenseStupidTimerFactory.jstatic_instance)))))


(JR.classPackage "LicenseStupidTimerFactory" "org.allbinary.time")

