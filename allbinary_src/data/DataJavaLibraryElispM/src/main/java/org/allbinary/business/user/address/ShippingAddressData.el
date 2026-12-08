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

(defclass ShippingAddressData (JObject)
  ())

(defvar ShippingAddressData.jcell_SETTOBILLINGADDRESS :jnone)
(defun ShippingAddressData.jstatic_SETTOBILLINGADDRESS ()
  (when (eq ShippingAddressData.jcell_SETTOBILLINGADDRESS :jnone) (setq ShippingAddressData.jcell_SETTOBILLINGADDRESS nil) (setq ShippingAddressData.jcell_SETTOBILLINGADDRESS "Set To Billing Address"))
  ShippingAddressData.jcell_SETTOBILLINGADDRESS)
(defun ShippingAddressData.jset_SETTOBILLINGADDRESS (value) (setq ShippingAddressData.jcell_SETTOBILLINGADDRESS value))
(gv-define-simple-setter ShippingAddressData.jstatic_SETTOBILLINGADDRESS ShippingAddressData.jset_SETTOBILLINGADDRESS)

(defvar ShippingAddressData.jcell_SELECT :jnone)
(defun ShippingAddressData.jstatic_SELECT ()
  (when (eq ShippingAddressData.jcell_SELECT :jnone) (setq ShippingAddressData.jcell_SELECT nil) (setq ShippingAddressData.jcell_SELECT "Select Shipping Address"))
  ShippingAddressData.jcell_SELECT)
(defun ShippingAddressData.jset_SELECT (value) (setq ShippingAddressData.jcell_SELECT value))
(gv-define-simple-setter ShippingAddressData.jstatic_SELECT ShippingAddressData.jset_SELECT)

(defvar ShippingAddressData.jcell_SELECTNAME :jnone)
(defun ShippingAddressData.jstatic_SELECTNAME ()
  (when (eq ShippingAddressData.jcell_SELECTNAME :jnone) (setq ShippingAddressData.jcell_SELECTNAME nil) (setq ShippingAddressData.jcell_SELECTNAME "SELECTSHIPPINGADDRESS"))
  ShippingAddressData.jcell_SELECTNAME)
(defun ShippingAddressData.jset_SELECTNAME (value) (setq ShippingAddressData.jcell_SELECTNAME value))
(gv-define-simple-setter ShippingAddressData.jstatic_SELECTNAME ShippingAddressData.jset_SELECTNAME)

(defvar ShippingAddressData.jcell_MULTIPLE :jnone)
(defun ShippingAddressData.jstatic_MULTIPLE ()
  (when (eq ShippingAddressData.jcell_MULTIPLE :jnone) (setq ShippingAddressData.jcell_MULTIPLE nil) (setq ShippingAddressData.jcell_MULTIPLE "SHIPPINGADDRESSES"))
  ShippingAddressData.jcell_MULTIPLE)
(defun ShippingAddressData.jset_MULTIPLE (value) (setq ShippingAddressData.jcell_MULTIPLE value))
(gv-define-simple-setter ShippingAddressData.jstatic_MULTIPLE ShippingAddressData.jset_MULTIPLE)

(defvar ShippingAddressData.jcell_SHIPPINGADDRESSES :jnone)
(defun ShippingAddressData.jstatic_SHIPPINGADDRESSES ()
  (when (eq ShippingAddressData.jcell_SHIPPINGADDRESSES :jnone) (setq ShippingAddressData.jcell_SHIPPINGADDRESSES nil) (setq ShippingAddressData.jcell_SHIPPINGADDRESSES "SHIPPINGADDRESSES"))
  ShippingAddressData.jcell_SHIPPINGADDRESSES)
(defun ShippingAddressData.jset_SHIPPINGADDRESSES (value) (setq ShippingAddressData.jcell_SHIPPINGADDRESSES value))
(gv-define-simple-setter ShippingAddressData.jstatic_SHIPPINGADDRESSES ShippingAddressData.jset_SHIPPINGADDRESSES)

(defvar ShippingAddressData.jcell_SHIPPINGADDRESS :jnone)
(defun ShippingAddressData.jstatic_SHIPPINGADDRESS ()
  (when (eq ShippingAddressData.jcell_SHIPPINGADDRESS :jnone) (setq ShippingAddressData.jcell_SHIPPINGADDRESS nil) (setq ShippingAddressData.jcell_SHIPPINGADDRESS "SHIPPINGADDRESS"))
  ShippingAddressData.jcell_SHIPPINGADDRESS)
(defun ShippingAddressData.jset_SHIPPINGADDRESS (value) (setq ShippingAddressData.jcell_SHIPPINGADDRESS value))
(gv-define-simple-setter ShippingAddressData.jstatic_SHIPPINGADDRESS ShippingAddressData.jset_SHIPPINGADDRESS)

(defvar ShippingAddressData.jcell_ID :jnone)
(defun ShippingAddressData.jstatic_ID ()
  (when (eq ShippingAddressData.jcell_ID :jnone) (setq ShippingAddressData.jcell_ID nil) (setq ShippingAddressData.jcell_ID "SHIPPINGADDRESS_ID"))
  ShippingAddressData.jcell_ID)
(defun ShippingAddressData.jset_ID (value) (setq ShippingAddressData.jcell_ID value))
(gv-define-simple-setter ShippingAddressData.jstatic_ID ShippingAddressData.jset_ID)

(defvar ShippingAddressData.jcell_ADDRESS :jnone)
(defun ShippingAddressData.jstatic_ADDRESS ()
  (when (eq ShippingAddressData.jcell_ADDRESS :jnone) (setq ShippingAddressData.jcell_ADDRESS nil) (setq ShippingAddressData.jcell_ADDRESS "SHIPPINGADDRESS_ADDRESS"))
  ShippingAddressData.jcell_ADDRESS)
(defun ShippingAddressData.jset_ADDRESS (value) (setq ShippingAddressData.jcell_ADDRESS value))
(gv-define-simple-setter ShippingAddressData.jstatic_ADDRESS ShippingAddressData.jset_ADDRESS)

(defvar ShippingAddressData.jcell_NAME :jnone)
(defun ShippingAddressData.jstatic_NAME ()
  (when (eq ShippingAddressData.jcell_NAME :jnone) (setq ShippingAddressData.jcell_NAME nil) (setq ShippingAddressData.jcell_NAME "SHIPPINGADDRESS_NAME"))
  ShippingAddressData.jcell_NAME)
(defun ShippingAddressData.jset_NAME (value) (setq ShippingAddressData.jcell_NAME value))
(gv-define-simple-setter ShippingAddressData.jstatic_NAME ShippingAddressData.jset_NAME)

(defvar ShippingAddressData.jcell_STREET :jnone)
(defun ShippingAddressData.jstatic_STREET ()
  (when (eq ShippingAddressData.jcell_STREET :jnone) (setq ShippingAddressData.jcell_STREET nil) (setq ShippingAddressData.jcell_STREET "SHIPPINGADDRESS_STREET"))
  ShippingAddressData.jcell_STREET)
(defun ShippingAddressData.jset_STREET (value) (setq ShippingAddressData.jcell_STREET value))
(gv-define-simple-setter ShippingAddressData.jstatic_STREET ShippingAddressData.jset_STREET)

(defvar ShippingAddressData.jcell_CITY :jnone)
(defun ShippingAddressData.jstatic_CITY ()
  (when (eq ShippingAddressData.jcell_CITY :jnone) (setq ShippingAddressData.jcell_CITY nil) (setq ShippingAddressData.jcell_CITY "SHIPPINGADDRESS_CITY"))
  ShippingAddressData.jcell_CITY)
(defun ShippingAddressData.jset_CITY (value) (setq ShippingAddressData.jcell_CITY value))
(gv-define-simple-setter ShippingAddressData.jstatic_CITY ShippingAddressData.jset_CITY)

(defvar ShippingAddressData.jcell_STATE :jnone)
(defun ShippingAddressData.jstatic_STATE ()
  (when (eq ShippingAddressData.jcell_STATE :jnone) (setq ShippingAddressData.jcell_STATE nil) (setq ShippingAddressData.jcell_STATE "SHIPPINGADDRESS_STATE"))
  ShippingAddressData.jcell_STATE)
(defun ShippingAddressData.jset_STATE (value) (setq ShippingAddressData.jcell_STATE value))
(gv-define-simple-setter ShippingAddressData.jstatic_STATE ShippingAddressData.jset_STATE)

(defvar ShippingAddressData.jcell_CODE :jnone)
(defun ShippingAddressData.jstatic_CODE ()
  (when (eq ShippingAddressData.jcell_CODE :jnone) (setq ShippingAddressData.jcell_CODE nil) (setq ShippingAddressData.jcell_CODE "SHIPPINGADDRESS_CODE"))
  ShippingAddressData.jcell_CODE)
(defun ShippingAddressData.jset_CODE (value) (setq ShippingAddressData.jcell_CODE value))
(gv-define-simple-setter ShippingAddressData.jstatic_CODE ShippingAddressData.jset_CODE)

(defvar ShippingAddressData.jcell_COUNTRY :jnone)
(defun ShippingAddressData.jstatic_COUNTRY ()
  (when (eq ShippingAddressData.jcell_COUNTRY :jnone) (setq ShippingAddressData.jcell_COUNTRY nil) (setq ShippingAddressData.jcell_COUNTRY "SHIPPINGADDRESS_COUNTRY"))
  ShippingAddressData.jcell_COUNTRY)
(defun ShippingAddressData.jset_COUNTRY (value) (setq ShippingAddressData.jcell_COUNTRY value))
(gv-define-simple-setter ShippingAddressData.jstatic_COUNTRY ShippingAddressData.jset_COUNTRY)

(defvar ShippingAddressData.jcell_TAX :jnone)
(defun ShippingAddressData.jstatic_TAX ()
  (when (eq ShippingAddressData.jcell_TAX :jnone) (setq ShippingAddressData.jcell_TAX nil) (setq ShippingAddressData.jcell_TAX "SHIPPINGADDRESS_TAX"))
  ShippingAddressData.jcell_TAX)
(defun ShippingAddressData.jset_TAX (value) (setq ShippingAddressData.jcell_TAX value))
(gv-define-simple-setter ShippingAddressData.jstatic_TAX ShippingAddressData.jset_TAX)

    
(defun ShippingAddressData.jnew_0 ()
  (let ((this (make-instance 'ShippingAddressData)))
    (ShippingAddressData.jinit_0 this)
    this))

(defun ShippingAddressData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "ShippingAddressData" "org.allbinary.business.user.address")

