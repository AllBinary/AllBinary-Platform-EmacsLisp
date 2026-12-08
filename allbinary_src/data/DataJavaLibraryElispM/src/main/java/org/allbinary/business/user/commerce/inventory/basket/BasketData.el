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
;;;; package org.allbinary.business.user.commerce.inventory.basket

(defclass BasketData (JObject)
  ())

(defvar BasketData.jcell_BASKET :jnone)
(defun BasketData.jstatic_BASKET ()
  (when (eq BasketData.jcell_BASKET :jnone) (setq BasketData.jcell_BASKET nil) (setq BasketData.jcell_BASKET "BASKET"))
  BasketData.jcell_BASKET)
(defun BasketData.jset_BASKET (value) (setq BasketData.jcell_BASKET value))
(gv-define-simple-setter BasketData.jstatic_BASKET BasketData.jset_BASKET)

(defvar BasketData.jcell_NAME :jnone)
(defun BasketData.jstatic_NAME ()
  (when (eq BasketData.jcell_NAME :jnone) (setq BasketData.jcell_NAME nil) (setq BasketData.jcell_NAME "NAME"))
  BasketData.jcell_NAME)
(defun BasketData.jset_NAME (value) (setq BasketData.jcell_NAME value))
(gv-define-simple-setter BasketData.jstatic_NAME BasketData.jset_NAME)

(defvar BasketData.jcell_BASKETREVIEW :jnone)
(defun BasketData.jstatic_BASKETREVIEW ()
  (when (eq BasketData.jcell_BASKETREVIEW :jnone) (setq BasketData.jcell_BASKETREVIEW nil) (setq BasketData.jcell_BASKETREVIEW "BASKET_REVIEW"))
  BasketData.jcell_BASKETREVIEW)
(defun BasketData.jset_BASKETREVIEW (value) (setq BasketData.jcell_BASKETREVIEW value))
(gv-define-simple-setter BasketData.jstatic_BASKETREVIEW BasketData.jset_BASKETREVIEW)

(defvar BasketData.jcell_TOTALWEIGHT :jnone)
(defun BasketData.jstatic_TOTALWEIGHT ()
  (when (eq BasketData.jcell_TOTALWEIGHT :jnone) (setq BasketData.jcell_TOTALWEIGHT nil) (setq BasketData.jcell_TOTALWEIGHT "BASKET_TOTALWEIGTH"))
  BasketData.jcell_TOTALWEIGHT)
(defun BasketData.jset_TOTALWEIGHT (value) (setq BasketData.jcell_TOTALWEIGHT value))
(gv-define-simple-setter BasketData.jstatic_TOTALWEIGHT BasketData.jset_TOTALWEIGHT)

(defvar BasketData.jcell_ITEMTOTAL :jnone)
(defun BasketData.jstatic_ITEMTOTAL ()
  (when (eq BasketData.jcell_ITEMTOTAL :jnone) (setq BasketData.jcell_ITEMTOTAL nil) (setq BasketData.jcell_ITEMTOTAL "BASKET_ITEMTOTAL"))
  BasketData.jcell_ITEMTOTAL)
(defun BasketData.jset_ITEMTOTAL (value) (setq BasketData.jcell_ITEMTOTAL value))
(gv-define-simple-setter BasketData.jstatic_ITEMTOTAL BasketData.jset_ITEMTOTAL)

(defvar BasketData.jcell_ITEMTOTALINBASKET :jnone)
(defun BasketData.jstatic_ITEMTOTALINBASKET ()
  (when (eq BasketData.jcell_ITEMTOTALINBASKET :jnone) (setq BasketData.jcell_ITEMTOTALINBASKET nil) (setq BasketData.jcell_ITEMTOTALINBASKET "BASKET_ITEMTOTALINBASKET"))
  BasketData.jcell_ITEMTOTALINBASKET)
(defun BasketData.jset_ITEMTOTALINBASKET (value) (setq BasketData.jcell_ITEMTOTALINBASKET value))
(gv-define-simple-setter BasketData.jstatic_ITEMTOTALINBASKET BasketData.jset_ITEMTOTALINBASKET)

(defvar BasketData.jcell_SUBTOTAL :jnone)
(defun BasketData.jstatic_SUBTOTAL ()
  (when (eq BasketData.jcell_SUBTOTAL :jnone) (setq BasketData.jcell_SUBTOTAL nil) (setq BasketData.jcell_SUBTOTAL "BASKET_SUBTOTAL"))
  BasketData.jcell_SUBTOTAL)
(defun BasketData.jset_SUBTOTAL (value) (setq BasketData.jcell_SUBTOTAL value))
(gv-define-simple-setter BasketData.jstatic_SUBTOTAL BasketData.jset_SUBTOTAL)

(defvar BasketData.jcell_ISEMPTY :jnone)
(defun BasketData.jstatic_ISEMPTY ()
  (when (eq BasketData.jcell_ISEMPTY :jnone) (setq BasketData.jcell_ISEMPTY nil) (setq BasketData.jcell_ISEMPTY "BASKET_ISEMPTY"))
  BasketData.jcell_ISEMPTY)
(defun BasketData.jset_ISEMPTY (value) (setq BasketData.jcell_ISEMPTY value))
(gv-define-simple-setter BasketData.jstatic_ISEMPTY BasketData.jset_ISEMPTY)

(defvar BasketData.jcell_INSERT :jnone)
(defun BasketData.jstatic_INSERT ()
  (when (eq BasketData.jcell_INSERT :jnone) (setq BasketData.jcell_INSERT nil) (setq BasketData.jcell_INSERT "BASKET_INSERT"))
  BasketData.jcell_INSERT)
(defun BasketData.jset_INSERT (value) (setq BasketData.jcell_INSERT value))
(gv-define-simple-setter BasketData.jstatic_INSERT BasketData.jset_INSERT)

(defvar BasketData.jcell_DELETE :jnone)
(defun BasketData.jstatic_DELETE ()
  (when (eq BasketData.jcell_DELETE :jnone) (setq BasketData.jcell_DELETE nil) (setq BasketData.jcell_DELETE "BASKET_DELETE"))
  BasketData.jcell_DELETE)
(defun BasketData.jset_DELETE (value) (setq BasketData.jcell_DELETE value))
(gv-define-simple-setter BasketData.jstatic_DELETE BasketData.jset_DELETE)

(defvar BasketData.jcell_ADJUST :jnone)
(defun BasketData.jstatic_ADJUST ()
  (when (eq BasketData.jcell_ADJUST :jnone) (setq BasketData.jcell_ADJUST nil) (setq BasketData.jcell_ADJUST "BASKET_ADJUST"))
  BasketData.jcell_ADJUST)
(defun BasketData.jset_ADJUST (value) (setq BasketData.jcell_ADJUST value))
(gv-define-simple-setter BasketData.jstatic_ADJUST BasketData.jset_ADJUST)

    
(defun BasketData.jnew_0 ()
  (let ((this (make-instance 'BasketData)))
    (BasketData.jinit_0 this)
    this))

(defun BasketData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "BasketData" "org.allbinary.business.user.commerce.inventory.basket")

