;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.business.advertisement

(defclass AppNameLicensingAdConfiguration (AdConfiguration)
  ())

    
(defun AppNameLicensingAdConfiguration.jnew_0 ()
  (let ((this (make-instance 'AppNameLicensingAdConfiguration)))
    (AppNameLicensingAdConfiguration.jinit_0 this)
    this))

(defun AppNameLicensingAdConfiguration.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AdConfiguration" 1 this (vector (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))) nil)))
  this)
(JR.inheritStatics "AppNameLicensingAdConfiguration" "AdConfiguration")


(JR.classPackage "AppNameLicensingAdConfiguration" "org.allbinary.business.advertisement")

