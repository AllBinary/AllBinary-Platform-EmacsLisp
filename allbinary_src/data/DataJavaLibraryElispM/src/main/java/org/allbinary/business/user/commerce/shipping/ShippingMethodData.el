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

(defclass ShippingMethodData (JObject)
  ())

(defvar ShippingMethodData.jcell_DESCRIPTION :jnone)
(defun ShippingMethodData.jstatic_DESCRIPTION ()
  (when (eq ShippingMethodData.jcell_DESCRIPTION :jnone) (setq ShippingMethodData.jcell_DESCRIPTION nil) (setq ShippingMethodData.jcell_DESCRIPTION "SHIPPINGMETHOD_DESCRIPTION"))
  ShippingMethodData.jcell_DESCRIPTION)
(defun ShippingMethodData.jset_DESCRIPTION (value) (setq ShippingMethodData.jcell_DESCRIPTION value))
(gv-define-simple-setter ShippingMethodData.jstatic_DESCRIPTION ShippingMethodData.jset_DESCRIPTION)

(defvar ShippingMethodData.jcell_DEFAULT :jnone)
(defun ShippingMethodData.jstatic_DEFAULT ()
  (when (eq ShippingMethodData.jcell_DEFAULT :jnone) (setq ShippingMethodData.jcell_DEFAULT nil) (setq ShippingMethodData.jcell_DEFAULT "SHIPPINGMETHOD_DEFAULT"))
  ShippingMethodData.jcell_DEFAULT)
(defun ShippingMethodData.jset_DEFAULT (value) (setq ShippingMethodData.jcell_DEFAULT value))
(gv-define-simple-setter ShippingMethodData.jstatic_DEFAULT ShippingMethodData.jset_DEFAULT)

(defvar ShippingMethodData.jcell_NAME :jnone)
(defun ShippingMethodData.jstatic_NAME ()
  (when (eq ShippingMethodData.jcell_NAME :jnone) (setq ShippingMethodData.jcell_NAME nil) (setq ShippingMethodData.jcell_NAME "SHIPPINGMETHOD_NAME"))
  ShippingMethodData.jcell_NAME)
(defun ShippingMethodData.jset_NAME (value) (setq ShippingMethodData.jcell_NAME value))
(gv-define-simple-setter ShippingMethodData.jstatic_NAME ShippingMethodData.jset_NAME)

(defvar ShippingMethodData.jcell_GROUP :jnone)
(defun ShippingMethodData.jstatic_GROUP ()
  (when (eq ShippingMethodData.jcell_GROUP :jnone) (setq ShippingMethodData.jcell_GROUP nil) (setq ShippingMethodData.jcell_GROUP "SHIPPINGMETHOD_GROUP"))
  ShippingMethodData.jcell_GROUP)
(defun ShippingMethodData.jset_GROUP (value) (setq ShippingMethodData.jcell_GROUP value))
(gv-define-simple-setter ShippingMethodData.jstatic_GROUP ShippingMethodData.jset_GROUP)

(defvar ShippingMethodData.jcell_COST :jnone)
(defun ShippingMethodData.jstatic_COST ()
  (when (eq ShippingMethodData.jcell_COST :jnone) (setq ShippingMethodData.jcell_COST nil) (setq ShippingMethodData.jcell_COST "SHIPPINGMETHOD_COST"))
  ShippingMethodData.jcell_COST)
(defun ShippingMethodData.jset_COST (value) (setq ShippingMethodData.jcell_COST value))
(gv-define-simple-setter ShippingMethodData.jstatic_COST ShippingMethodData.jset_COST)

    
(defun ShippingMethodData.jnew_0 ()
  (let ((this (make-instance 'ShippingMethodData)))
    (ShippingMethodData.jinit_0 this)
    this))

(defun ShippingMethodData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "ShippingMethodData" "org.allbinary.business.user.commerce.shipping")

