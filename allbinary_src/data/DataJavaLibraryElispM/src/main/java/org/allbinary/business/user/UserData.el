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
;;;; package org.allbinary.business.user

(defclass UserData (JObject)
  ())

(defvar UserData.jcell_MAXLEN :jnone)
(defun UserData.jstatic_MAXLEN ()
  (when (eq UserData.jcell_MAXLEN :jnone) (setq UserData.jcell_MAXLEN 0) (setq UserData.jcell_MAXLEN 250))
  UserData.jcell_MAXLEN)
(defun UserData.jset_MAXLEN (value) (setq UserData.jcell_MAXLEN value))
(gv-define-simple-setter UserData.jstatic_MAXLEN UserData.jset_MAXLEN)

(defvar UserData.jcell_NAME :jnone)
(defun UserData.jstatic_NAME ()
  (when (eq UserData.jcell_NAME :jnone) (setq UserData.jcell_NAME nil) (setq UserData.jcell_NAME "USER_NAME"))
  UserData.jcell_NAME)
(defun UserData.jset_NAME (value) (setq UserData.jcell_NAME value))
(gv-define-simple-setter UserData.jstatic_NAME UserData.jset_NAME)

(defvar UserData.jcell_USERNAME :jnone)
(defun UserData.jstatic_USERNAME ()
  (when (eq UserData.jcell_USERNAME :jnone) (setq UserData.jcell_USERNAME nil) (setq UserData.jcell_USERNAME "CUSTOMER_USER_NAME"))
  UserData.jcell_USERNAME)
(defun UserData.jset_USERNAME (value) (setq UserData.jcell_USERNAME value))
(gv-define-simple-setter UserData.jstatic_USERNAME UserData.jset_USERNAME)

(defvar UserData.jcell_PASSWORD :jnone)
(defun UserData.jstatic_PASSWORD ()
  (when (eq UserData.jcell_PASSWORD :jnone) (setq UserData.jcell_PASSWORD nil) (setq UserData.jcell_PASSWORD "CUSTOMER_PASSWORD"))
  UserData.jcell_PASSWORD)
(defun UserData.jset_PASSWORD (value) (setq UserData.jcell_PASSWORD value))
(gv-define-simple-setter UserData.jstatic_PASSWORD UserData.jset_PASSWORD)

(defvar UserData.jcell_PREFIXNAME :jnone)
(defun UserData.jstatic_PREFIXNAME ()
  (when (eq UserData.jcell_PREFIXNAME :jnone) (setq UserData.jcell_PREFIXNAME nil) (setq UserData.jcell_PREFIXNAME "CUSTOMER_PREFIX_NAME"))
  UserData.jcell_PREFIXNAME)
(defun UserData.jset_PREFIXNAME (value) (setq UserData.jcell_PREFIXNAME value))
(gv-define-simple-setter UserData.jstatic_PREFIXNAME UserData.jset_PREFIXNAME)

(defvar UserData.jcell_FIRSTNAME :jnone)
(defun UserData.jstatic_FIRSTNAME ()
  (when (eq UserData.jcell_FIRSTNAME :jnone) (setq UserData.jcell_FIRSTNAME nil) (setq UserData.jcell_FIRSTNAME "CUSTOMER_FIRST_NAME"))
  UserData.jcell_FIRSTNAME)
(defun UserData.jset_FIRSTNAME (value) (setq UserData.jcell_FIRSTNAME value))
(gv-define-simple-setter UserData.jstatic_FIRSTNAME UserData.jset_FIRSTNAME)

(defvar UserData.jcell_LASTNAME :jnone)
(defun UserData.jstatic_LASTNAME ()
  (when (eq UserData.jcell_LASTNAME :jnone) (setq UserData.jcell_LASTNAME nil) (setq UserData.jcell_LASTNAME "CUSTOMER_LAST_NAME"))
  UserData.jcell_LASTNAME)
(defun UserData.jset_LASTNAME (value) (setq UserData.jcell_LASTNAME value))
(gv-define-simple-setter UserData.jstatic_LASTNAME UserData.jset_LASTNAME)

(defvar UserData.jcell_MIDDLENAME :jnone)
(defun UserData.jstatic_MIDDLENAME ()
  (when (eq UserData.jcell_MIDDLENAME :jnone) (setq UserData.jcell_MIDDLENAME nil) (setq UserData.jcell_MIDDLENAME "CUSTOMER_MIDDLE_NAME"))
  UserData.jcell_MIDDLENAME)
(defun UserData.jset_MIDDLENAME (value) (setq UserData.jcell_MIDDLENAME value))
(gv-define-simple-setter UserData.jstatic_MIDDLENAME UserData.jset_MIDDLENAME)

(defvar UserData.jcell_SUFFIXNAME :jnone)
(defun UserData.jstatic_SUFFIXNAME ()
  (when (eq UserData.jcell_SUFFIXNAME :jnone) (setq UserData.jcell_SUFFIXNAME nil) (setq UserData.jcell_SUFFIXNAME "CUSTOMER_SUFFIX_NAME"))
  UserData.jcell_SUFFIXNAME)
(defun UserData.jset_SUFFIXNAME (value) (setq UserData.jcell_SUFFIXNAME value))
(gv-define-simple-setter UserData.jstatic_SUFFIXNAME UserData.jset_SUFFIXNAME)

(defvar UserData.jcell_COMPANY :jnone)
(defun UserData.jstatic_COMPANY ()
  (when (eq UserData.jcell_COMPANY :jnone) (setq UserData.jcell_COMPANY nil) (setq UserData.jcell_COMPANY "CUSTOMER_COMPANY"))
  UserData.jcell_COMPANY)
(defun UserData.jset_COMPANY (value) (setq UserData.jcell_COMPANY value))
(gv-define-simple-setter UserData.jstatic_COMPANY UserData.jset_COMPANY)

(defvar UserData.jcell_POSITIONATCOMPANY :jnone)
(defun UserData.jstatic_POSITIONATCOMPANY ()
  (when (eq UserData.jcell_POSITIONATCOMPANY :jnone) (setq UserData.jcell_POSITIONATCOMPANY nil) (setq UserData.jcell_POSITIONATCOMPANY "CUSTOMER_POSITION_AT_COMPANY"))
  UserData.jcell_POSITIONATCOMPANY)
(defun UserData.jset_POSITIONATCOMPANY (value) (setq UserData.jcell_POSITIONATCOMPANY value))
(gv-define-simple-setter UserData.jstatic_POSITIONATCOMPANY UserData.jset_POSITIONATCOMPANY)

(defvar UserData.jcell_MAINEMAIL :jnone)
(defun UserData.jstatic_MAINEMAIL ()
  (when (eq UserData.jcell_MAINEMAIL :jnone) (setq UserData.jcell_MAINEMAIL nil) (setq UserData.jcell_MAINEMAIL "CUSTOMER_MAIN_EMAIL"))
  UserData.jcell_MAINEMAIL)
(defun UserData.jset_MAINEMAIL (value) (setq UserData.jcell_MAINEMAIL value))
(gv-define-simple-setter UserData.jstatic_MAINEMAIL UserData.jset_MAINEMAIL)

(defvar UserData.jcell_SECONDARYEMAIL :jnone)
(defun UserData.jstatic_SECONDARYEMAIL ()
  (when (eq UserData.jcell_SECONDARYEMAIL :jnone) (setq UserData.jcell_SECONDARYEMAIL nil) (setq UserData.jcell_SECONDARYEMAIL "CUSTOMER_SECONDARY_EMAIL"))
  UserData.jcell_SECONDARYEMAIL)
(defun UserData.jset_SECONDARYEMAIL (value) (setq UserData.jcell_SECONDARYEMAIL value))
(gv-define-simple-setter UserData.jstatic_SECONDARYEMAIL UserData.jset_SECONDARYEMAIL)

(defvar UserData.jcell_HOMEPHONE :jnone)
(defun UserData.jstatic_HOMEPHONE ()
  (when (eq UserData.jcell_HOMEPHONE :jnone) (setq UserData.jcell_HOMEPHONE nil) (setq UserData.jcell_HOMEPHONE "CUSTOMER_HOME_PHONE"))
  UserData.jcell_HOMEPHONE)
(defun UserData.jset_HOMEPHONE (value) (setq UserData.jcell_HOMEPHONE value))
(gv-define-simple-setter UserData.jstatic_HOMEPHONE UserData.jset_HOMEPHONE)

(defvar UserData.jcell_CELLPHONE :jnone)
(defun UserData.jstatic_CELLPHONE ()
  (when (eq UserData.jcell_CELLPHONE :jnone) (setq UserData.jcell_CELLPHONE nil) (setq UserData.jcell_CELLPHONE "CUSTOMER_CELL_PHONE"))
  UserData.jcell_CELLPHONE)
(defun UserData.jset_CELLPHONE (value) (setq UserData.jcell_CELLPHONE value))
(gv-define-simple-setter UserData.jstatic_CELLPHONE UserData.jset_CELLPHONE)

(defvar UserData.jcell_WORKPHONE :jnone)
(defun UserData.jstatic_WORKPHONE ()
  (when (eq UserData.jcell_WORKPHONE :jnone) (setq UserData.jcell_WORKPHONE nil) (setq UserData.jcell_WORKPHONE "CUSTOMER_WORK_PHONE"))
  UserData.jcell_WORKPHONE)
(defun UserData.jset_WORKPHONE (value) (setq UserData.jcell_WORKPHONE value))
(gv-define-simple-setter UserData.jstatic_WORKPHONE UserData.jset_WORKPHONE)

(defvar UserData.jcell_OTHERCONTACT :jnone)
(defun UserData.jstatic_OTHERCONTACT ()
  (when (eq UserData.jcell_OTHERCONTACT :jnone) (setq UserData.jcell_OTHERCONTACT nil) (setq UserData.jcell_OTHERCONTACT "CUSTOMER_OTHER_CONTACT"))
  UserData.jcell_OTHERCONTACT)
(defun UserData.jset_OTHERCONTACT (value) (setq UserData.jcell_OTHERCONTACT value))
(gv-define-simple-setter UserData.jstatic_OTHERCONTACT UserData.jset_OTHERCONTACT)

(defvar UserData.jcell_ELECTRONICDEVICE :jnone)
(defun UserData.jstatic_ELECTRONICDEVICE ()
  (when (eq UserData.jcell_ELECTRONICDEVICE :jnone) (setq UserData.jcell_ELECTRONICDEVICE nil) (setq UserData.jcell_ELECTRONICDEVICE "CUSTOMER_ELECTRONIC_DEVICE"))
  UserData.jcell_ELECTRONICDEVICE)
(defun UserData.jset_ELECTRONICDEVICE (value) (setq UserData.jcell_ELECTRONICDEVICE value))
(gv-define-simple-setter UserData.jstatic_ELECTRONICDEVICE UserData.jset_ELECTRONICDEVICE)

(defvar UserData.jcell_FAX :jnone)
(defun UserData.jstatic_FAX ()
  (when (eq UserData.jcell_FAX :jnone) (setq UserData.jcell_FAX nil) (setq UserData.jcell_FAX "CUSTOMER_FAX"))
  UserData.jcell_FAX)
(defun UserData.jset_FAX (value) (setq UserData.jcell_FAX value))
(gv-define-simple-setter UserData.jstatic_FAX UserData.jset_FAX)

(defvar UserData.jcell_SECRET :jnone)
(defun UserData.jstatic_SECRET ()
  (when (eq UserData.jcell_SECRET :jnone) (setq UserData.jcell_SECRET nil) (setq UserData.jcell_SECRET "CUSTOMER_SECRET"))
  UserData.jcell_SECRET)
(defun UserData.jset_SECRET (value) (setq UserData.jcell_SECRET value))
(gv-define-simple-setter UserData.jstatic_SECRET UserData.jset_SECRET)

(defvar UserData.jcell_PERMISSIONS :jnone)
(defun UserData.jstatic_PERMISSIONS ()
  (when (eq UserData.jcell_PERMISSIONS :jnone) (setq UserData.jcell_PERMISSIONS nil) (setq UserData.jcell_PERMISSIONS "CUSTOMER_PERMISSIONS"))
  UserData.jcell_PERMISSIONS)
(defun UserData.jset_PERMISSIONS (value) (setq UserData.jcell_PERMISSIONS value))
(gv-define-simple-setter UserData.jstatic_PERMISSIONS UserData.jset_PERMISSIONS)

(defvar UserData.jcell_CONFIGURATION :jnone)
(defun UserData.jstatic_CONFIGURATION ()
  (when (eq UserData.jcell_CONFIGURATION :jnone) (setq UserData.jcell_CONFIGURATION nil) (setq UserData.jcell_CONFIGURATION "CUSTOMER_CONFIGURATION"))
  UserData.jcell_CONFIGURATION)
(defun UserData.jset_CONFIGURATION (value) (setq UserData.jcell_CONFIGURATION value))
(gv-define-simple-setter UserData.jstatic_CONFIGURATION UserData.jset_CONFIGURATION)

    
(defun UserData.jnew_0 ()
  (let ((this (make-instance 'UserData)))
    (UserData.jinit_0 this)
    this))

(defun UserData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "UserData" "org.allbinary.business.user")

