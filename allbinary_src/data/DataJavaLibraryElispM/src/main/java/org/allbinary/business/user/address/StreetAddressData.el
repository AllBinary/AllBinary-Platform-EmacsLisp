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

(defclass StreetAddressData (JObject)
  ())

(defvar StreetAddressData.jcell_MAX :jnone)
(defun StreetAddressData.jstatic_MAX ()
  (when (eq StreetAddressData.jcell_MAX :jnone) (setq StreetAddressData.jcell_MAX 0) (setq StreetAddressData.jcell_MAX 255))
  StreetAddressData.jcell_MAX)
(defun StreetAddressData.jset_MAX (value) (setq StreetAddressData.jcell_MAX value))
(gv-define-simple-setter StreetAddressData.jstatic_MAX StreetAddressData.jset_MAX)

(defvar StreetAddressData.jcell_MIN :jnone)
(defun StreetAddressData.jstatic_MIN ()
  (when (eq StreetAddressData.jcell_MIN :jnone) (setq StreetAddressData.jcell_MIN 0) (setq StreetAddressData.jcell_MIN 0))
  StreetAddressData.jcell_MIN)
(defun StreetAddressData.jset_MIN (value) (setq StreetAddressData.jcell_MIN value))
(gv-define-simple-setter StreetAddressData.jstatic_MIN StreetAddressData.jset_MIN)

(defvar StreetAddressData.jcell_FORM :jnone)
(defun StreetAddressData.jstatic_FORM ()
  (when (eq StreetAddressData.jcell_FORM :jnone) (setq StreetAddressData.jcell_FORM nil) (setq StreetAddressData.jcell_FORM "FORM"))
  StreetAddressData.jcell_FORM)
(defun StreetAddressData.jset_FORM (value) (setq StreetAddressData.jcell_FORM value))
(gv-define-simple-setter StreetAddressData.jstatic_FORM StreetAddressData.jset_FORM)

(defvar StreetAddressData.jcell_STATES :jnone)
(defun StreetAddressData.jstatic_STATES ()
  (when (eq StreetAddressData.jcell_STATES :jnone) (setq StreetAddressData.jcell_STATES nil) (setq StreetAddressData.jcell_STATES "STATES"))
  StreetAddressData.jcell_STATES)
(defun StreetAddressData.jset_STATES (value) (setq StreetAddressData.jcell_STATES value))
(gv-define-simple-setter StreetAddressData.jstatic_STATES StreetAddressData.jset_STATES)

(defvar StreetAddressData.jcell_NUMBEROFADDRESSES :jnone)
(defun StreetAddressData.jstatic_NUMBEROFADDRESSES ()
  (when (eq StreetAddressData.jcell_NUMBEROFADDRESSES :jnone) (setq StreetAddressData.jcell_NUMBEROFADDRESSES nil) (setq StreetAddressData.jcell_NUMBEROFADDRESSES "STREETADDRESS_NUMBEROFADDRESSES"))
  StreetAddressData.jcell_NUMBEROFADDRESSES)
(defun StreetAddressData.jset_NUMBEROFADDRESSES (value) (setq StreetAddressData.jcell_NUMBEROFADDRESSES value))
(gv-define-simple-setter StreetAddressData.jstatic_NUMBEROFADDRESSES StreetAddressData.jset_NUMBEROFADDRESSES)

(defvar StreetAddressData.jcell_ID :jnone)
(defun StreetAddressData.jstatic_ID ()
  (when (eq StreetAddressData.jcell_ID :jnone) (setq StreetAddressData.jcell_ID nil) (setq StreetAddressData.jcell_ID "STREETADDRESS_ID"))
  StreetAddressData.jcell_ID)
(defun StreetAddressData.jset_ID (value) (setq StreetAddressData.jcell_ID value))
(gv-define-simple-setter StreetAddressData.jstatic_ID StreetAddressData.jset_ID)

(defvar StreetAddressData.jcell_DEFAULT :jnone)
(defun StreetAddressData.jstatic_DEFAULT ()
  (when (eq StreetAddressData.jcell_DEFAULT :jnone) (setq StreetAddressData.jcell_DEFAULT nil) (setq StreetAddressData.jcell_DEFAULT "STREETADDRESS_DEFAULT_ADDRESS"))
  StreetAddressData.jcell_DEFAULT)
(defun StreetAddressData.jset_DEFAULT (value) (setq StreetAddressData.jcell_DEFAULT value))
(gv-define-simple-setter StreetAddressData.jstatic_DEFAULT StreetAddressData.jset_DEFAULT)

(defvar StreetAddressData.jcell_ADDRESS :jnone)
(defun StreetAddressData.jstatic_ADDRESS ()
  (when (eq StreetAddressData.jcell_ADDRESS :jnone) (setq StreetAddressData.jcell_ADDRESS nil) (setq StreetAddressData.jcell_ADDRESS "STREETADDRESS_ADDRESS"))
  StreetAddressData.jcell_ADDRESS)
(defun StreetAddressData.jset_ADDRESS (value) (setq StreetAddressData.jcell_ADDRESS value))
(gv-define-simple-setter StreetAddressData.jstatic_ADDRESS StreetAddressData.jset_ADDRESS)

(defvar StreetAddressData.jcell_NAME :jnone)
(defun StreetAddressData.jstatic_NAME ()
  (when (eq StreetAddressData.jcell_NAME :jnone) (setq StreetAddressData.jcell_NAME nil) (setq StreetAddressData.jcell_NAME "STREETADDRESS_NAME"))
  StreetAddressData.jcell_NAME)
(defun StreetAddressData.jset_NAME (value) (setq StreetAddressData.jcell_NAME value))
(gv-define-simple-setter StreetAddressData.jstatic_NAME StreetAddressData.jset_NAME)

(defvar StreetAddressData.jcell_STREET :jnone)
(defun StreetAddressData.jstatic_STREET ()
  (when (eq StreetAddressData.jcell_STREET :jnone) (setq StreetAddressData.jcell_STREET nil) (setq StreetAddressData.jcell_STREET "STREETADDRESS_STREET"))
  StreetAddressData.jcell_STREET)
(defun StreetAddressData.jset_STREET (value) (setq StreetAddressData.jcell_STREET value))
(gv-define-simple-setter StreetAddressData.jstatic_STREET StreetAddressData.jset_STREET)

(defvar StreetAddressData.jcell_CITY :jnone)
(defun StreetAddressData.jstatic_CITY ()
  (when (eq StreetAddressData.jcell_CITY :jnone) (setq StreetAddressData.jcell_CITY nil) (setq StreetAddressData.jcell_CITY "STREETADDRESS_CITY"))
  StreetAddressData.jcell_CITY)
(defun StreetAddressData.jset_CITY (value) (setq StreetAddressData.jcell_CITY value))
(gv-define-simple-setter StreetAddressData.jstatic_CITY StreetAddressData.jset_CITY)

(defvar StreetAddressData.jcell_STATE :jnone)
(defun StreetAddressData.jstatic_STATE ()
  (when (eq StreetAddressData.jcell_STATE :jnone) (setq StreetAddressData.jcell_STATE nil) (setq StreetAddressData.jcell_STATE "STREETADDRESS_STATE"))
  StreetAddressData.jcell_STATE)
(defun StreetAddressData.jset_STATE (value) (setq StreetAddressData.jcell_STATE value))
(gv-define-simple-setter StreetAddressData.jstatic_STATE StreetAddressData.jset_STATE)

(defvar StreetAddressData.jcell_CODE :jnone)
(defun StreetAddressData.jstatic_CODE ()
  (when (eq StreetAddressData.jcell_CODE :jnone) (setq StreetAddressData.jcell_CODE nil) (setq StreetAddressData.jcell_CODE "STREETADDRESS_CODE"))
  StreetAddressData.jcell_CODE)
(defun StreetAddressData.jset_CODE (value) (setq StreetAddressData.jcell_CODE value))
(gv-define-simple-setter StreetAddressData.jstatic_CODE StreetAddressData.jset_CODE)

(defvar StreetAddressData.jcell_COUNTRY :jnone)
(defun StreetAddressData.jstatic_COUNTRY ()
  (when (eq StreetAddressData.jcell_COUNTRY :jnone) (setq StreetAddressData.jcell_COUNTRY nil) (setq StreetAddressData.jcell_COUNTRY "STREETADDRESS_COUNTRY"))
  StreetAddressData.jcell_COUNTRY)
(defun StreetAddressData.jset_COUNTRY (value) (setq StreetAddressData.jcell_COUNTRY value))
(gv-define-simple-setter StreetAddressData.jstatic_COUNTRY StreetAddressData.jset_COUNTRY)

    
(defun StreetAddressData.jnew_0 ()
  (let ((this (make-instance 'StreetAddressData)))
    (StreetAddressData.jinit_0 this)
    this))

(defun StreetAddressData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "StreetAddressData" "org.allbinary.business.user.address")

