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
;;;; package org.allbinary.business.user.commerce.money.payment

(defclass PaymentData (JObject)
  ())

(defvar PaymentData.jcell_MIN :jnone)
(defun PaymentData.jstatic_MIN ()
  (when (eq PaymentData.jcell_MIN :jnone) (setq PaymentData.jcell_MIN 0) (setq PaymentData.jcell_MIN 4))
  PaymentData.jcell_MIN)
(defun PaymentData.jset_MIN (value) (setq PaymentData.jcell_MIN value))
(gv-define-simple-setter PaymentData.jstatic_MIN PaymentData.jset_MIN)

(defvar PaymentData.jcell_MAX :jnone)
(defun PaymentData.jstatic_MAX ()
  (when (eq PaymentData.jcell_MAX :jnone) (setq PaymentData.jcell_MAX 0) (setq PaymentData.jcell_MAX 19))
  PaymentData.jcell_MAX)
(defun PaymentData.jset_MAX (value) (setq PaymentData.jcell_MAX value))
(gv-define-simple-setter PaymentData.jstatic_MAX PaymentData.jset_MAX)

(defvar PaymentData.jcell_ADDNEW :jnone)
(defun PaymentData.jstatic_ADDNEW ()
  (when (eq PaymentData.jcell_ADDNEW :jnone) (setq PaymentData.jcell_ADDNEW nil) (setq PaymentData.jcell_ADDNEW "Add New Payment"))
  PaymentData.jcell_ADDNEW)
(defun PaymentData.jset_ADDNEW (value) (setq PaymentData.jcell_ADDNEW value))
(gv-define-simple-setter PaymentData.jstatic_ADDNEW PaymentData.jset_ADDNEW)

(defvar PaymentData.jcell_VIEW :jnone)
(defun PaymentData.jstatic_VIEW ()
  (when (eq PaymentData.jcell_VIEW :jnone) (setq PaymentData.jcell_VIEW nil) (setq PaymentData.jcell_VIEW "View Payment"))
  PaymentData.jcell_VIEW)
(defun PaymentData.jset_VIEW (value) (setq PaymentData.jcell_VIEW value))
(gv-define-simple-setter PaymentData.jstatic_VIEW PaymentData.jset_VIEW)

(defvar PaymentData.jcell_SELECT :jnone)
(defun PaymentData.jstatic_SELECT ()
  (when (eq PaymentData.jcell_SELECT :jnone) (setq PaymentData.jcell_SELECT nil) (setq PaymentData.jcell_SELECT "Select Payment"))
  PaymentData.jcell_SELECT)
(defun PaymentData.jset_SELECT (value) (setq PaymentData.jcell_SELECT value))
(gv-define-simple-setter PaymentData.jstatic_SELECT PaymentData.jset_SELECT)

(defvar PaymentData.jcell_CHANGE :jnone)
(defun PaymentData.jstatic_CHANGE ()
  (when (eq PaymentData.jcell_CHANGE :jnone) (setq PaymentData.jcell_CHANGE nil) (setq PaymentData.jcell_CHANGE "Change Payment"))
  PaymentData.jcell_CHANGE)
(defun PaymentData.jset_CHANGE (value) (setq PaymentData.jcell_CHANGE value))
(gv-define-simple-setter PaymentData.jstatic_CHANGE PaymentData.jset_CHANGE)

(defvar PaymentData.jcell_PAYMENT :jnone)
(defun PaymentData.jstatic_PAYMENT ()
  (when (eq PaymentData.jcell_PAYMENT :jnone) (setq PaymentData.jcell_PAYMENT nil) (setq PaymentData.jcell_PAYMENT "PAYMENT"))
  PaymentData.jcell_PAYMENT)
(defun PaymentData.jset_PAYMENT (value) (setq PaymentData.jcell_PAYMENT value))
(gv-define-simple-setter PaymentData.jstatic_PAYMENT PaymentData.jset_PAYMENT)

(defvar PaymentData.jcell_METHOD :jnone)
(defun PaymentData.jstatic_METHOD ()
  (when (eq PaymentData.jcell_METHOD :jnone) (setq PaymentData.jcell_METHOD nil) (setq PaymentData.jcell_METHOD "PAYMENT_METHOD"))
  PaymentData.jcell_METHOD)
(defun PaymentData.jset_METHOD (value) (setq PaymentData.jcell_METHOD value))
(gv-define-simple-setter PaymentData.jstatic_METHOD PaymentData.jset_METHOD)

(defvar PaymentData.jcell_ID :jnone)
(defun PaymentData.jstatic_ID ()
  (when (eq PaymentData.jcell_ID :jnone) (setq PaymentData.jcell_ID nil) (setq PaymentData.jcell_ID "PAYMENT_ID"))
  PaymentData.jcell_ID)
(defun PaymentData.jset_ID (value) (setq PaymentData.jcell_ID value))
(gv-define-simple-setter PaymentData.jstatic_ID PaymentData.jset_ID)

(defvar PaymentData.jcell_NUMBER :jnone)
(defun PaymentData.jstatic_NUMBER ()
  (when (eq PaymentData.jcell_NUMBER :jnone) (setq PaymentData.jcell_NUMBER nil) (setq PaymentData.jcell_NUMBER "PAYMENT_NUMBER"))
  PaymentData.jcell_NUMBER)
(defun PaymentData.jset_NUMBER (value) (setq PaymentData.jcell_NUMBER value))
(gv-define-simple-setter PaymentData.jstatic_NUMBER PaymentData.jset_NUMBER)

(defvar PaymentData.jcell_NAME :jnone)
(defun PaymentData.jstatic_NAME ()
  (when (eq PaymentData.jcell_NAME :jnone) (setq PaymentData.jcell_NAME nil) (setq PaymentData.jcell_NAME "PAYMENT_NAME"))
  PaymentData.jcell_NAME)
(defun PaymentData.jset_NAME (value) (setq PaymentData.jcell_NAME value))
(gv-define-simple-setter PaymentData.jstatic_NAME PaymentData.jset_NAME)

(defvar PaymentData.jcell_TYPE :jnone)
(defun PaymentData.jstatic_TYPE ()
  (when (eq PaymentData.jcell_TYPE :jnone) (setq PaymentData.jcell_TYPE nil) (setq PaymentData.jcell_TYPE "PAYMENT_TYPE"))
  PaymentData.jcell_TYPE)
(defun PaymentData.jset_TYPE (value) (setq PaymentData.jcell_TYPE value))
(gv-define-simple-setter PaymentData.jstatic_TYPE PaymentData.jset_TYPE)

(defvar PaymentData.jcell_EXPIRATION :jnone)
(defun PaymentData.jstatic_EXPIRATION ()
  (when (eq PaymentData.jcell_EXPIRATION :jnone) (setq PaymentData.jcell_EXPIRATION nil) (setq PaymentData.jcell_EXPIRATION "PAYMENT_EXPIRATION"))
  PaymentData.jcell_EXPIRATION)
(defun PaymentData.jset_EXPIRATION (value) (setq PaymentData.jcell_EXPIRATION value))
(gv-define-simple-setter PaymentData.jstatic_EXPIRATION PaymentData.jset_EXPIRATION)

(defvar PaymentData.jcell_TENDERTYPE :jnone)
(defun PaymentData.jstatic_TENDERTYPE ()
  (when (eq PaymentData.jcell_TENDERTYPE :jnone) (setq PaymentData.jcell_TENDERTYPE nil) (setq PaymentData.jcell_TENDERTYPE "PAYMENT_TENDERTYPE"))
  PaymentData.jcell_TENDERTYPE)
(defun PaymentData.jset_TENDERTYPE (value) (setq PaymentData.jcell_TENDERTYPE value))
(gv-define-simple-setter PaymentData.jstatic_TENDERTYPE PaymentData.jset_TENDERTYPE)

(defvar PaymentData.jcell_TRANSACTIONTYPE :jnone)
(defun PaymentData.jstatic_TRANSACTIONTYPE ()
  (when (eq PaymentData.jcell_TRANSACTIONTYPE :jnone) (setq PaymentData.jcell_TRANSACTIONTYPE nil) (setq PaymentData.jcell_TRANSACTIONTYPE "PAYMENT_TRANSACTIONTYPE"))
  PaymentData.jcell_TRANSACTIONTYPE)
(defun PaymentData.jset_TRANSACTIONTYPE (value) (setq PaymentData.jcell_TRANSACTIONTYPE value))
(gv-define-simple-setter PaymentData.jstatic_TRANSACTIONTYPE PaymentData.jset_TRANSACTIONTYPE)

(defvar PaymentData.jcell_ABA :jnone)
(defun PaymentData.jstatic_ABA ()
  (when (eq PaymentData.jcell_ABA :jnone) (setq PaymentData.jcell_ABA nil) (setq PaymentData.jcell_ABA "PAYMENT_ABA"))
  PaymentData.jcell_ABA)
(defun PaymentData.jset_ABA (value) (setq PaymentData.jcell_ABA value))
(gv-define-simple-setter PaymentData.jstatic_ABA PaymentData.jset_ABA)

(defvar PaymentData.jcell_ACCOUNT :jnone)
(defun PaymentData.jstatic_ACCOUNT ()
  (when (eq PaymentData.jcell_ACCOUNT :jnone) (setq PaymentData.jcell_ACCOUNT nil) (setq PaymentData.jcell_ACCOUNT "PAYMENT_ACCOUNT"))
  PaymentData.jcell_ACCOUNT)
(defun PaymentData.jset_ACCOUNT (value) (setq PaymentData.jcell_ACCOUNT value))
(gv-define-simple-setter PaymentData.jstatic_ACCOUNT PaymentData.jset_ACCOUNT)

(defvar PaymentData.jcell_ACCOUNTTYPE :jnone)
(defun PaymentData.jstatic_ACCOUNTTYPE ()
  (when (eq PaymentData.jcell_ACCOUNTTYPE :jnone) (setq PaymentData.jcell_ACCOUNTTYPE nil) (setq PaymentData.jcell_ACCOUNTTYPE "PAYMENT_ACCOUNTTYPE"))
  PaymentData.jcell_ACCOUNTTYPE)
(defun PaymentData.jset_ACCOUNTTYPE (value) (setq PaymentData.jcell_ACCOUNTTYPE value))
(gv-define-simple-setter PaymentData.jstatic_ACCOUNTTYPE PaymentData.jset_ACCOUNTTYPE)

(defvar PaymentData.jcell_AUTHORIZATIONCODE :jnone)
(defun PaymentData.jstatic_AUTHORIZATIONCODE ()
  (when (eq PaymentData.jcell_AUTHORIZATIONCODE :jnone) (setq PaymentData.jcell_AUTHORIZATIONCODE nil) (setq PaymentData.jcell_AUTHORIZATIONCODE "PAYMENT_AUTHORIZATIONCODE"))
  PaymentData.jcell_AUTHORIZATIONCODE)
(defun PaymentData.jset_AUTHORIZATIONCODE (value) (setq PaymentData.jcell_AUTHORIZATIONCODE value))
(gv-define-simple-setter PaymentData.jstatic_AUTHORIZATIONCODE PaymentData.jset_AUTHORIZATIONCODE)

(defvar PaymentData.jcell_CHECKNUMBER :jnone)
(defun PaymentData.jstatic_CHECKNUMBER ()
  (when (eq PaymentData.jcell_CHECKNUMBER :jnone) (setq PaymentData.jcell_CHECKNUMBER nil) (setq PaymentData.jcell_CHECKNUMBER "PAYMENT_CHECKNUMBER"))
  PaymentData.jcell_CHECKNUMBER)
(defun PaymentData.jset_CHECKNUMBER (value) (setq PaymentData.jcell_CHECKNUMBER value))
(gv-define-simple-setter PaymentData.jstatic_CHECKNUMBER PaymentData.jset_CHECKNUMBER)

(defvar PaymentData.jcell_CHECKTYPE :jnone)
(defun PaymentData.jstatic_CHECKTYPE ()
  (when (eq PaymentData.jcell_CHECKTYPE :jnone) (setq PaymentData.jcell_CHECKTYPE nil) (setq PaymentData.jcell_CHECKTYPE "PAYMENT_CHECKTYPE"))
  PaymentData.jcell_CHECKTYPE)
(defun PaymentData.jset_CHECKTYPE (value) (setq PaymentData.jcell_CHECKTYPE value))
(gv-define-simple-setter PaymentData.jstatic_CHECKTYPE PaymentData.jset_CHECKTYPE)

(defvar PaymentData.jcell_DRIVERSLICENSE :jnone)
(defun PaymentData.jstatic_DRIVERSLICENSE ()
  (when (eq PaymentData.jcell_DRIVERSLICENSE :jnone) (setq PaymentData.jcell_DRIVERSLICENSE nil) (setq PaymentData.jcell_DRIVERSLICENSE "PAYMENT_DRIVERSLICENSE"))
  PaymentData.jcell_DRIVERSLICENSE)
(defun PaymentData.jset_DRIVERSLICENSE (value) (setq PaymentData.jcell_DRIVERSLICENSE value))
(gv-define-simple-setter PaymentData.jstatic_DRIVERSLICENSE PaymentData.jset_DRIVERSLICENSE)

(defvar PaymentData.jcell_MAGNETICINKCHECKREADER :jnone)
(defun PaymentData.jstatic_MAGNETICINKCHECKREADER ()
  (when (eq PaymentData.jcell_MAGNETICINKCHECKREADER :jnone) (setq PaymentData.jcell_MAGNETICINKCHECKREADER nil) (setq PaymentData.jcell_MAGNETICINKCHECKREADER "PAYMENT_MAGNETICINKCHECKREADER"))
  PaymentData.jcell_MAGNETICINKCHECKREADER)
(defun PaymentData.jset_MAGNETICINKCHECKREADER (value) (setq PaymentData.jcell_MAGNETICINKCHECKREADER value))
(gv-define-simple-setter PaymentData.jstatic_MAGNETICINKCHECKREADER PaymentData.jset_MAGNETICINKCHECKREADER)

(defun PaymentData.jnew_0 ()
  (let ((this (make-instance 'PaymentData)))
    (PaymentData.jinit_0 this)
    this))

(defun PaymentData.jinit_0 (this)
  this)


(JR.classPackage "PaymentData" "org.allbinary.business.user.commerce.money.payment")

