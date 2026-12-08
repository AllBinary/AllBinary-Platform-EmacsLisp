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
;;;; package org.allbinary.business.user.commerce.inventory.order

(defclass OrderData (JObject)
  ())

(defvar OrderData.jcell_ORDERS :jnone)
(defun OrderData.jstatic_ORDERS ()
  (when (eq OrderData.jcell_ORDERS :jnone) (setq OrderData.jcell_ORDERS nil) (setq OrderData.jcell_ORDERS "ORDERS"))
  OrderData.jcell_ORDERS)
(defun OrderData.jset_ORDERS (value) (setq OrderData.jcell_ORDERS value))
(gv-define-simple-setter OrderData.jstatic_ORDERS OrderData.jset_ORDERS)

(defvar OrderData.jcell_ORDER :jnone)
(defun OrderData.jstatic_ORDER ()
  (when (eq OrderData.jcell_ORDER :jnone) (setq OrderData.jcell_ORDER nil) (setq OrderData.jcell_ORDER "ORDER"))
  OrderData.jcell_ORDER)
(defun OrderData.jset_ORDER (value) (setq OrderData.jcell_ORDER value))
(gv-define-simple-setter OrderData.jstatic_ORDER OrderData.jset_ORDER)

(defvar OrderData.jcell_ID :jnone)
(defun OrderData.jstatic_ID ()
  (when (eq OrderData.jcell_ID :jnone) (setq OrderData.jcell_ID nil) (setq OrderData.jcell_ID "ORDER_ID"))
  OrderData.jcell_ID)
(defun OrderData.jset_ID (value) (setq OrderData.jcell_ID value))
(gv-define-simple-setter OrderData.jstatic_ID OrderData.jset_ID)

(defvar OrderData.jcell_CUSTOMERCOMMENT :jnone)
(defun OrderData.jstatic_CUSTOMERCOMMENT ()
  (when (eq OrderData.jcell_CUSTOMERCOMMENT :jnone) (setq OrderData.jcell_CUSTOMERCOMMENT nil) (setq OrderData.jcell_CUSTOMERCOMMENT "ORDER_CUSTOMER_COMMENT"))
  OrderData.jcell_CUSTOMERCOMMENT)
(defun OrderData.jset_CUSTOMERCOMMENT (value) (setq OrderData.jcell_CUSTOMERCOMMENT value))
(gv-define-simple-setter OrderData.jstatic_CUSTOMERCOMMENT OrderData.jset_CUSTOMERCOMMENT)

(defvar OrderData.jcell_CUSTOMERCANCELCOMMENT :jnone)
(defun OrderData.jstatic_CUSTOMERCANCELCOMMENT ()
  (when (eq OrderData.jcell_CUSTOMERCANCELCOMMENT :jnone) (setq OrderData.jcell_CUSTOMERCANCELCOMMENT nil) (setq OrderData.jcell_CUSTOMERCANCELCOMMENT "ORDER_CUSTOMER_CANCEL_COMMENT"))
  OrderData.jcell_CUSTOMERCANCELCOMMENT)
(defun OrderData.jset_CUSTOMERCANCELCOMMENT (value) (setq OrderData.jcell_CUSTOMERCANCELCOMMENT value))
(gv-define-simple-setter OrderData.jstatic_CUSTOMERCANCELCOMMENT OrderData.jset_CUSTOMERCANCELCOMMENT)

(defvar OrderData.jcell_STORECOMMENT :jnone)
(defun OrderData.jstatic_STORECOMMENT ()
  (when (eq OrderData.jcell_STORECOMMENT :jnone) (setq OrderData.jcell_STORECOMMENT nil) (setq OrderData.jcell_STORECOMMENT "ORDER_STORE_COMMENT"))
  OrderData.jcell_STORECOMMENT)
(defun OrderData.jset_STORECOMMENT (value) (setq OrderData.jcell_STORECOMMENT value))
(gv-define-simple-setter OrderData.jstatic_STORECOMMENT OrderData.jset_STORECOMMENT)

(defvar OrderData.jcell_STORECANCELCOMMENT :jnone)
(defun OrderData.jstatic_STORECANCELCOMMENT ()
  (when (eq OrderData.jcell_STORECANCELCOMMENT :jnone) (setq OrderData.jcell_STORECANCELCOMMENT nil) (setq OrderData.jcell_STORECANCELCOMMENT "ORDER_STORE_CANCEL_COMMENT"))
  OrderData.jcell_STORECANCELCOMMENT)
(defun OrderData.jset_STORECANCELCOMMENT (value) (setq OrderData.jcell_STORECANCELCOMMENT value))
(gv-define-simple-setter OrderData.jstatic_STORECANCELCOMMENT OrderData.jset_STORECANCELCOMMENT)

(defun OrderData.jnew_0 ()
  (let ((this (make-instance 'OrderData)))
    (OrderData.jinit_0 this)
    this))

(defun OrderData.jinit_0 (this)
  this)


(JR.classPackage "OrderData" "org.allbinary.business.user.commerce.inventory.order")

