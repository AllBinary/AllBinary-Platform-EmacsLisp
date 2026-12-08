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
;;;; package org.allbinary.business.user.commerce.money.tax.components

(defclass TaxData (JObject)
  ())

(defvar TaxData.jcell_NAME :jnone)
(defun TaxData.jstatic_NAME ()
  (when (eq TaxData.jcell_NAME :jnone) (setq TaxData.jcell_NAME nil) (setq TaxData.jcell_NAME "TAX_NAME"))
  TaxData.jcell_NAME)
(defun TaxData.jset_NAME (value) (setq TaxData.jcell_NAME value))
(gv-define-simple-setter TaxData.jstatic_NAME TaxData.jset_NAME)

(defvar TaxData.jcell_RATE :jnone)
(defun TaxData.jstatic_RATE ()
  (when (eq TaxData.jcell_RATE :jnone) (setq TaxData.jcell_RATE nil) (setq TaxData.jcell_RATE "TAX_RATE"))
  TaxData.jcell_RATE)
(defun TaxData.jset_RATE (value) (setq TaxData.jcell_RATE value))
(gv-define-simple-setter TaxData.jstatic_RATE TaxData.jset_RATE)

    
(defun TaxData.jnew_0 ()
  (let ((this (make-instance 'TaxData)))
    (TaxData.jinit_0 this)
    this))

(defun TaxData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "TaxData" "org.allbinary.business.user.commerce.money.tax.components")

