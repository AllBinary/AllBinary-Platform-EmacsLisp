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
;;;; package org.allbinary.business.user.commerce.shipping

(defclass ShippingMethodsData (JObject)
  ())

(defvar ShippingMethodsData.jcell_SHIPPINGMETHODSORDERSUMMARIES :jnone)
(defun ShippingMethodsData.jstatic_SHIPPINGMETHODSORDERSUMMARIES ()
  (when (eq ShippingMethodsData.jcell_SHIPPINGMETHODSORDERSUMMARIES :jnone) (setq ShippingMethodsData.jcell_SHIPPINGMETHODSORDERSUMMARIES nil) (setq ShippingMethodsData.jcell_SHIPPINGMETHODSORDERSUMMARIES "SHIPPINGMETHODS_ORDERSUMMARIES"))
  ShippingMethodsData.jcell_SHIPPINGMETHODSORDERSUMMARIES)
(defun ShippingMethodsData.jset_SHIPPINGMETHODSORDERSUMMARIES (value) (setq ShippingMethodsData.jcell_SHIPPINGMETHODSORDERSUMMARIES value))
(gv-define-simple-setter ShippingMethodsData.jstatic_SHIPPINGMETHODSORDERSUMMARIES ShippingMethodsData.jset_SHIPPINGMETHODSORDERSUMMARIES)

(defvar ShippingMethodsData.jcell_SHIPPINGMETHODORDERSUMMARY :jnone)
(defun ShippingMethodsData.jstatic_SHIPPINGMETHODORDERSUMMARY ()
  (when (eq ShippingMethodsData.jcell_SHIPPINGMETHODORDERSUMMARY :jnone) (setq ShippingMethodsData.jcell_SHIPPINGMETHODORDERSUMMARY nil) (setq ShippingMethodsData.jcell_SHIPPINGMETHODORDERSUMMARY "SHIPPINGMETHOD_ORDERSUMMARY"))
  ShippingMethodsData.jcell_SHIPPINGMETHODORDERSUMMARY)
(defun ShippingMethodsData.jset_SHIPPINGMETHODORDERSUMMARY (value) (setq ShippingMethodsData.jcell_SHIPPINGMETHODORDERSUMMARY value))
(gv-define-simple-setter ShippingMethodsData.jstatic_SHIPPINGMETHODORDERSUMMARY ShippingMethodsData.jset_SHIPPINGMETHODORDERSUMMARY)

(defvar ShippingMethodsData.jcell_SHIPPINGMETHODS :jnone)
(defun ShippingMethodsData.jstatic_SHIPPINGMETHODS ()
  (when (eq ShippingMethodsData.jcell_SHIPPINGMETHODS :jnone) (setq ShippingMethodsData.jcell_SHIPPINGMETHODS nil) (setq ShippingMethodsData.jcell_SHIPPINGMETHODS "SHIPPINGMETHODS"))
  ShippingMethodsData.jcell_SHIPPINGMETHODS)
(defun ShippingMethodsData.jset_SHIPPINGMETHODS (value) (setq ShippingMethodsData.jcell_SHIPPINGMETHODS value))
(gv-define-simple-setter ShippingMethodsData.jstatic_SHIPPINGMETHODS ShippingMethodsData.jset_SHIPPINGMETHODS)

(defvar ShippingMethodsData.jcell_NAME :jnone)
(defun ShippingMethodsData.jstatic_NAME ()
  (when (eq ShippingMethodsData.jcell_NAME :jnone) (setq ShippingMethodsData.jcell_NAME nil) (setq ShippingMethodsData.jcell_NAME "SHIPPINGMETHODS_NAME"))
  ShippingMethodsData.jcell_NAME)
(defun ShippingMethodsData.jset_NAME (value) (setq ShippingMethodsData.jcell_NAME value))
(gv-define-simple-setter ShippingMethodsData.jstatic_NAME ShippingMethodsData.jset_NAME)

(defvar ShippingMethodsData.jcell_SHIPPINGCOST :jnone)
(defun ShippingMethodsData.jstatic_SHIPPINGCOST ()
  (when (eq ShippingMethodsData.jcell_SHIPPINGCOST :jnone) (setq ShippingMethodsData.jcell_SHIPPINGCOST nil) (setq ShippingMethodsData.jcell_SHIPPINGCOST "SHIPPINGMETHOD_SHIPPINGCOST"))
  ShippingMethodsData.jcell_SHIPPINGCOST)
(defun ShippingMethodsData.jset_SHIPPINGCOST (value) (setq ShippingMethodsData.jcell_SHIPPINGCOST value))
(gv-define-simple-setter ShippingMethodsData.jstatic_SHIPPINGCOST ShippingMethodsData.jset_SHIPPINGCOST)

(defvar ShippingMethodsData.jcell_TAXRATE :jnone)
(defun ShippingMethodsData.jstatic_TAXRATE ()
  (when (eq ShippingMethodsData.jcell_TAXRATE :jnone) (setq ShippingMethodsData.jcell_TAXRATE nil) (setq ShippingMethodsData.jcell_TAXRATE "SHIPPINGMETHOD_TAXRATE"))
  ShippingMethodsData.jcell_TAXRATE)
(defun ShippingMethodsData.jset_TAXRATE (value) (setq ShippingMethodsData.jcell_TAXRATE value))
(gv-define-simple-setter ShippingMethodsData.jstatic_TAXRATE ShippingMethodsData.jset_TAXRATE)

(defvar ShippingMethodsData.jcell_SUBTOTAL :jnone)
(defun ShippingMethodsData.jstatic_SUBTOTAL ()
  (when (eq ShippingMethodsData.jcell_SUBTOTAL :jnone) (setq ShippingMethodsData.jcell_SUBTOTAL nil) (setq ShippingMethodsData.jcell_SUBTOTAL "SHIPPINGMETHOD_SUBTOTAL"))
  ShippingMethodsData.jcell_SUBTOTAL)
(defun ShippingMethodsData.jset_SUBTOTAL (value) (setq ShippingMethodsData.jcell_SUBTOTAL value))
(gv-define-simple-setter ShippingMethodsData.jstatic_SUBTOTAL ShippingMethodsData.jset_SUBTOTAL)

(defvar ShippingMethodsData.jcell_TAX :jnone)
(defun ShippingMethodsData.jstatic_TAX ()
  (when (eq ShippingMethodsData.jcell_TAX :jnone) (setq ShippingMethodsData.jcell_TAX nil) (setq ShippingMethodsData.jcell_TAX "SHIPPINGMETHOD_TAX"))
  ShippingMethodsData.jcell_TAX)
(defun ShippingMethodsData.jset_TAX (value) (setq ShippingMethodsData.jcell_TAX value))
(gv-define-simple-setter ShippingMethodsData.jstatic_TAX ShippingMethodsData.jset_TAX)

(defvar ShippingMethodsData.jcell_TOTAL :jnone)
(defun ShippingMethodsData.jstatic_TOTAL ()
  (when (eq ShippingMethodsData.jcell_TOTAL :jnone) (setq ShippingMethodsData.jcell_TOTAL nil) (setq ShippingMethodsData.jcell_TOTAL "SHIPPINGMETHOD_TOTAL"))
  ShippingMethodsData.jcell_TOTAL)
(defun ShippingMethodsData.jset_TOTAL (value) (setq ShippingMethodsData.jcell_TOTAL value))
(gv-define-simple-setter ShippingMethodsData.jstatic_TOTAL ShippingMethodsData.jset_TOTAL)

(defun ShippingMethodsData.jnew_0 ()
  (let ((this (make-instance 'ShippingMethodsData)))
    (ShippingMethodsData.jinit_0 this)
    this))

(defun ShippingMethodsData.jinit_0 (this)
  this)


(JR.classPackage "ShippingMethodsData" "org.allbinary.business.user.commerce.shipping")

