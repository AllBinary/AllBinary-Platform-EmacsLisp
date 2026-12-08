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
;;;; package org.allbinary.business.user.address

(defclass BillingAddressData (JObject)
  ())

(defvar BillingAddressData.jcell_MAX :jnone)
(defun BillingAddressData.jstatic_MAX ()
  (when (eq BillingAddressData.jcell_MAX :jnone) (setq BillingAddressData.jcell_MAX 0) (setq BillingAddressData.jcell_MAX 255))
  BillingAddressData.jcell_MAX)
(defun BillingAddressData.jset_MAX (value) (setq BillingAddressData.jcell_MAX value))
(gv-define-simple-setter BillingAddressData.jstatic_MAX BillingAddressData.jset_MAX)

(defvar BillingAddressData.jcell_MIN :jnone)
(defun BillingAddressData.jstatic_MIN ()
  (when (eq BillingAddressData.jcell_MIN :jnone) (setq BillingAddressData.jcell_MIN 0) (setq BillingAddressData.jcell_MIN 0))
  BillingAddressData.jcell_MIN)
(defun BillingAddressData.jset_MIN (value) (setq BillingAddressData.jcell_MIN value))
(gv-define-simple-setter BillingAddressData.jstatic_MIN BillingAddressData.jset_MIN)

(defvar BillingAddressData.jcell_MULTIPLE :jnone)
(defun BillingAddressData.jstatic_MULTIPLE ()
  (when (eq BillingAddressData.jcell_MULTIPLE :jnone) (setq BillingAddressData.jcell_MULTIPLE nil) (setq BillingAddressData.jcell_MULTIPLE "BILLINGADDRESSES"))
  BillingAddressData.jcell_MULTIPLE)
(defun BillingAddressData.jset_MULTIPLE (value) (setq BillingAddressData.jcell_MULTIPLE value))
(gv-define-simple-setter BillingAddressData.jstatic_MULTIPLE BillingAddressData.jset_MULTIPLE)

(defvar BillingAddressData.jcell_STATES :jnone)
(defun BillingAddressData.jstatic_STATES ()
  (when (eq BillingAddressData.jcell_STATES :jnone) (setq BillingAddressData.jcell_STATES nil) (setq BillingAddressData.jcell_STATES "BILLINGADDRESS_STATES"))
  BillingAddressData.jcell_STATES)
(defun BillingAddressData.jset_STATES (value) (setq BillingAddressData.jcell_STATES value))
(gv-define-simple-setter BillingAddressData.jstatic_STATES BillingAddressData.jset_STATES)

(defvar BillingAddressData.jcell_SETTOSHIPPINGADDRESS :jnone)
(defun BillingAddressData.jstatic_SETTOSHIPPINGADDRESS ()
  (when (eq BillingAddressData.jcell_SETTOSHIPPINGADDRESS :jnone) (setq BillingAddressData.jcell_SETTOSHIPPINGADDRESS nil) (setq BillingAddressData.jcell_SETTOSHIPPINGADDRESS "Set To Shipping Address"))
  BillingAddressData.jcell_SETTOSHIPPINGADDRESS)
(defun BillingAddressData.jset_SETTOSHIPPINGADDRESS (value) (setq BillingAddressData.jcell_SETTOSHIPPINGADDRESS value))
(gv-define-simple-setter BillingAddressData.jstatic_SETTOSHIPPINGADDRESS BillingAddressData.jset_SETTOSHIPPINGADDRESS)

(defvar BillingAddressData.jcell_SELECT :jnone)
(defun BillingAddressData.jstatic_SELECT ()
  (when (eq BillingAddressData.jcell_SELECT :jnone) (setq BillingAddressData.jcell_SELECT nil) (setq BillingAddressData.jcell_SELECT "Select Billing Address"))
  BillingAddressData.jcell_SELECT)
(defun BillingAddressData.jset_SELECT (value) (setq BillingAddressData.jcell_SELECT value))
(gv-define-simple-setter BillingAddressData.jstatic_SELECT BillingAddressData.jset_SELECT)

(defvar BillingAddressData.jcell_SETTOSHIPPINGADDRESSNAME :jnone)
(defun BillingAddressData.jstatic_SETTOSHIPPINGADDRESSNAME ()
  (when (eq BillingAddressData.jcell_SETTOSHIPPINGADDRESSNAME :jnone) (setq BillingAddressData.jcell_SETTOSHIPPINGADDRESSNAME nil) (setq BillingAddressData.jcell_SETTOSHIPPINGADDRESSNAME "SETTOSHIPPINGADDRESS"))
  BillingAddressData.jcell_SETTOSHIPPINGADDRESSNAME)
(defun BillingAddressData.jset_SETTOSHIPPINGADDRESSNAME (value) (setq BillingAddressData.jcell_SETTOSHIPPINGADDRESSNAME value))
(gv-define-simple-setter BillingAddressData.jstatic_SETTOSHIPPINGADDRESSNAME BillingAddressData.jset_SETTOSHIPPINGADDRESSNAME)

(defvar BillingAddressData.jcell_BILLINGADDRESSES :jnone)
(defun BillingAddressData.jstatic_BILLINGADDRESSES ()
  (when (eq BillingAddressData.jcell_BILLINGADDRESSES :jnone) (setq BillingAddressData.jcell_BILLINGADDRESSES nil) (setq BillingAddressData.jcell_BILLINGADDRESSES "BILLINGADDRESSES"))
  BillingAddressData.jcell_BILLINGADDRESSES)
(defun BillingAddressData.jset_BILLINGADDRESSES (value) (setq BillingAddressData.jcell_BILLINGADDRESSES value))
(gv-define-simple-setter BillingAddressData.jstatic_BILLINGADDRESSES BillingAddressData.jset_BILLINGADDRESSES)

(defvar BillingAddressData.jcell_BILLINGADDRESS :jnone)
(defun BillingAddressData.jstatic_BILLINGADDRESS ()
  (when (eq BillingAddressData.jcell_BILLINGADDRESS :jnone) (setq BillingAddressData.jcell_BILLINGADDRESS nil) (setq BillingAddressData.jcell_BILLINGADDRESS "BILLINGADDRESS"))
  BillingAddressData.jcell_BILLINGADDRESS)
(defun BillingAddressData.jset_BILLINGADDRESS (value) (setq BillingAddressData.jcell_BILLINGADDRESS value))
(gv-define-simple-setter BillingAddressData.jstatic_BILLINGADDRESS BillingAddressData.jset_BILLINGADDRESS)

(defvar BillingAddressData.jcell_ID :jnone)
(defun BillingAddressData.jstatic_ID ()
  (when (eq BillingAddressData.jcell_ID :jnone) (setq BillingAddressData.jcell_ID nil) (setq BillingAddressData.jcell_ID "BILLINGADDRESS_ID"))
  BillingAddressData.jcell_ID)
(defun BillingAddressData.jset_ID (value) (setq BillingAddressData.jcell_ID value))
(gv-define-simple-setter BillingAddressData.jstatic_ID BillingAddressData.jset_ID)

(defvar BillingAddressData.jcell_ADDRESS :jnone)
(defun BillingAddressData.jstatic_ADDRESS ()
  (when (eq BillingAddressData.jcell_ADDRESS :jnone) (setq BillingAddressData.jcell_ADDRESS nil) (setq BillingAddressData.jcell_ADDRESS "BILLINGADDRESS_ADDRESS"))
  BillingAddressData.jcell_ADDRESS)
(defun BillingAddressData.jset_ADDRESS (value) (setq BillingAddressData.jcell_ADDRESS value))
(gv-define-simple-setter BillingAddressData.jstatic_ADDRESS BillingAddressData.jset_ADDRESS)

(defvar BillingAddressData.jcell_NAME :jnone)
(defun BillingAddressData.jstatic_NAME ()
  (when (eq BillingAddressData.jcell_NAME :jnone) (setq BillingAddressData.jcell_NAME nil) (setq BillingAddressData.jcell_NAME "BILLINGADDRESS_NAME"))
  BillingAddressData.jcell_NAME)
(defun BillingAddressData.jset_NAME (value) (setq BillingAddressData.jcell_NAME value))
(gv-define-simple-setter BillingAddressData.jstatic_NAME BillingAddressData.jset_NAME)

(defvar BillingAddressData.jcell_STREET :jnone)
(defun BillingAddressData.jstatic_STREET ()
  (when (eq BillingAddressData.jcell_STREET :jnone) (setq BillingAddressData.jcell_STREET nil) (setq BillingAddressData.jcell_STREET "BILLINGADDRESS_STREET"))
  BillingAddressData.jcell_STREET)
(defun BillingAddressData.jset_STREET (value) (setq BillingAddressData.jcell_STREET value))
(gv-define-simple-setter BillingAddressData.jstatic_STREET BillingAddressData.jset_STREET)

(defvar BillingAddressData.jcell_CITY :jnone)
(defun BillingAddressData.jstatic_CITY ()
  (when (eq BillingAddressData.jcell_CITY :jnone) (setq BillingAddressData.jcell_CITY nil) (setq BillingAddressData.jcell_CITY "BILLINGADDRESS_CITY"))
  BillingAddressData.jcell_CITY)
(defun BillingAddressData.jset_CITY (value) (setq BillingAddressData.jcell_CITY value))
(gv-define-simple-setter BillingAddressData.jstatic_CITY BillingAddressData.jset_CITY)

(defvar BillingAddressData.jcell_STATE :jnone)
(defun BillingAddressData.jstatic_STATE ()
  (when (eq BillingAddressData.jcell_STATE :jnone) (setq BillingAddressData.jcell_STATE nil) (setq BillingAddressData.jcell_STATE "BILLINGADDRESS_STATE"))
  BillingAddressData.jcell_STATE)
(defun BillingAddressData.jset_STATE (value) (setq BillingAddressData.jcell_STATE value))
(gv-define-simple-setter BillingAddressData.jstatic_STATE BillingAddressData.jset_STATE)

(defvar BillingAddressData.jcell_CODE :jnone)
(defun BillingAddressData.jstatic_CODE ()
  (when (eq BillingAddressData.jcell_CODE :jnone) (setq BillingAddressData.jcell_CODE nil) (setq BillingAddressData.jcell_CODE "BILLINGADDRESS_CODE"))
  BillingAddressData.jcell_CODE)
(defun BillingAddressData.jset_CODE (value) (setq BillingAddressData.jcell_CODE value))
(gv-define-simple-setter BillingAddressData.jstatic_CODE BillingAddressData.jset_CODE)

(defvar BillingAddressData.jcell_COUNTRY :jnone)
(defun BillingAddressData.jstatic_COUNTRY ()
  (when (eq BillingAddressData.jcell_COUNTRY :jnone) (setq BillingAddressData.jcell_COUNTRY nil) (setq BillingAddressData.jcell_COUNTRY "BILLINGADDRESS_COUNTRY"))
  BillingAddressData.jcell_COUNTRY)
(defun BillingAddressData.jset_COUNTRY (value) (setq BillingAddressData.jcell_COUNTRY value))
(gv-define-simple-setter BillingAddressData.jstatic_COUNTRY BillingAddressData.jset_COUNTRY)

    
(defun BillingAddressData.jnew_0 ()
  (let ((this (make-instance 'BillingAddressData)))
    (BillingAddressData.jinit_0 this)
    this))

(defun BillingAddressData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "BillingAddressData" "org.allbinary.business.user.address")

