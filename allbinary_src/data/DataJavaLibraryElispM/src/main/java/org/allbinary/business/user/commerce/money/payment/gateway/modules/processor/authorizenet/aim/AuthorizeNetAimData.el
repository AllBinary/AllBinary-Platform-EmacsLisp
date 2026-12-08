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
;;;; package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim

(defclass AuthorizeNetAimData (JObject)
  ())

(defvar AuthorizeNetAimData.jcell_X_DELIM_DATA :jnone)
(defun AuthorizeNetAimData.jstatic_X_DELIM_DATA ()
  (when (eq AuthorizeNetAimData.jcell_X_DELIM_DATA :jnone) (setq AuthorizeNetAimData.jcell_X_DELIM_DATA nil) (setq AuthorizeNetAimData.jcell_X_DELIM_DATA "x_delim_data"))
  AuthorizeNetAimData.jcell_X_DELIM_DATA)
(defun AuthorizeNetAimData.jset_X_DELIM_DATA (value) (setq AuthorizeNetAimData.jcell_X_DELIM_DATA value))
(gv-define-simple-setter AuthorizeNetAimData.jstatic_X_DELIM_DATA AuthorizeNetAimData.jset_X_DELIM_DATA)

(defvar AuthorizeNetAimData.jcell_X_DELIM_CHAR :jnone)
(defun AuthorizeNetAimData.jstatic_X_DELIM_CHAR ()
  (when (eq AuthorizeNetAimData.jcell_X_DELIM_CHAR :jnone) (setq AuthorizeNetAimData.jcell_X_DELIM_CHAR nil) (setq AuthorizeNetAimData.jcell_X_DELIM_CHAR "x_delim_char"))
  AuthorizeNetAimData.jcell_X_DELIM_CHAR)
(defun AuthorizeNetAimData.jset_X_DELIM_CHAR (value) (setq AuthorizeNetAimData.jcell_X_DELIM_CHAR value))
(gv-define-simple-setter AuthorizeNetAimData.jstatic_X_DELIM_CHAR AuthorizeNetAimData.jset_X_DELIM_CHAR)

(defvar AuthorizeNetAimData.jcell_X_ENCAP_CHAR :jnone)
(defun AuthorizeNetAimData.jstatic_X_ENCAP_CHAR ()
  (when (eq AuthorizeNetAimData.jcell_X_ENCAP_CHAR :jnone) (setq AuthorizeNetAimData.jcell_X_ENCAP_CHAR nil) (setq AuthorizeNetAimData.jcell_X_ENCAP_CHAR "x_encap_char"))
  AuthorizeNetAimData.jcell_X_ENCAP_CHAR)
(defun AuthorizeNetAimData.jset_X_ENCAP_CHAR (value) (setq AuthorizeNetAimData.jcell_X_ENCAP_CHAR value))
(gv-define-simple-setter AuthorizeNetAimData.jstatic_X_ENCAP_CHAR AuthorizeNetAimData.jset_X_ENCAP_CHAR)

(defvar AuthorizeNetAimData.jcell_X_AUTHENTICATION_INDICATOR :jnone)
(defun AuthorizeNetAimData.jstatic_X_AUTHENTICATION_INDICATOR ()
  (when (eq AuthorizeNetAimData.jcell_X_AUTHENTICATION_INDICATOR :jnone) (setq AuthorizeNetAimData.jcell_X_AUTHENTICATION_INDICATOR nil) (setq AuthorizeNetAimData.jcell_X_AUTHENTICATION_INDICATOR "x_authentication_indicator"))
  AuthorizeNetAimData.jcell_X_AUTHENTICATION_INDICATOR)
(defun AuthorizeNetAimData.jset_X_AUTHENTICATION_INDICATOR (value) (setq AuthorizeNetAimData.jcell_X_AUTHENTICATION_INDICATOR value))
(gv-define-simple-setter AuthorizeNetAimData.jstatic_X_AUTHENTICATION_INDICATOR AuthorizeNetAimData.jset_X_AUTHENTICATION_INDICATOR)

(defvar AuthorizeNetAimData.jcell_X_CARDHOLDER_AUTHENTICATION_VALUE :jnone)
(defun AuthorizeNetAimData.jstatic_X_CARDHOLDER_AUTHENTICATION_VALUE ()
  (when (eq AuthorizeNetAimData.jcell_X_CARDHOLDER_AUTHENTICATION_VALUE :jnone) (setq AuthorizeNetAimData.jcell_X_CARDHOLDER_AUTHENTICATION_VALUE nil) (setq AuthorizeNetAimData.jcell_X_CARDHOLDER_AUTHENTICATION_VALUE "x_cardholder_authentication_value"))
  AuthorizeNetAimData.jcell_X_CARDHOLDER_AUTHENTICATION_VALUE)
(defun AuthorizeNetAimData.jset_X_CARDHOLDER_AUTHENTICATION_VALUE (value) (setq AuthorizeNetAimData.jcell_X_CARDHOLDER_AUTHENTICATION_VALUE value))
(gv-define-simple-setter AuthorizeNetAimData.jstatic_X_CARDHOLDER_AUTHENTICATION_VALUE AuthorizeNetAimData.jset_X_CARDHOLDER_AUTHENTICATION_VALUE)

(defvar AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_NUM :jnone)
(defun AuthorizeNetAimData.jstatic_X_DRIVERS_LICENSE_NUM ()
  (when (eq AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_NUM :jnone) (setq AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_NUM nil) (setq AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_NUM "x_drivers_license_num"))
  AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_NUM)
(defun AuthorizeNetAimData.jset_X_DRIVERS_LICENSE_NUM (value) (setq AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_NUM value))
(gv-define-simple-setter AuthorizeNetAimData.jstatic_X_DRIVERS_LICENSE_NUM AuthorizeNetAimData.jset_X_DRIVERS_LICENSE_NUM)

(defvar AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_STATE :jnone)
(defun AuthorizeNetAimData.jstatic_X_DRIVERS_LICENSE_STATE ()
  (when (eq AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_STATE :jnone) (setq AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_STATE nil) (setq AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_STATE "x_drivers_license_state"))
  AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_STATE)
(defun AuthorizeNetAimData.jset_X_DRIVERS_LICENSE_STATE (value) (setq AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_STATE value))
(gv-define-simple-setter AuthorizeNetAimData.jstatic_X_DRIVERS_LICENSE_STATE AuthorizeNetAimData.jset_X_DRIVERS_LICENSE_STATE)

(defvar AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_DOB :jnone)
(defun AuthorizeNetAimData.jstatic_X_DRIVERS_LICENSE_DOB ()
  (when (eq AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_DOB :jnone) (setq AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_DOB nil) (setq AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_DOB "x_drivers_license_dob"))
  AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_DOB)
(defun AuthorizeNetAimData.jset_X_DRIVERS_LICENSE_DOB (value) (setq AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_DOB value))
(gv-define-simple-setter AuthorizeNetAimData.jstatic_X_DRIVERS_LICENSE_DOB AuthorizeNetAimData.jset_X_DRIVERS_LICENSE_DOB)

    
(defun AuthorizeNetAimData.jnew_0 ()
  (let ((this (make-instance 'AuthorizeNetAimData)))
    (AuthorizeNetAimData.jinit_0 this)
    this))

(defun AuthorizeNetAimData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "AuthorizeNetAimData" "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim")

