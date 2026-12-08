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
;;;; package org.allbinary.business.user.commerce.inventory

(defclass InventoryData (JObject)
  ())

(defvar InventoryData.jcell_INVENTORY :jnone)
(defun InventoryData.jstatic_INVENTORY ()
  (when (eq InventoryData.jcell_INVENTORY :jnone) (setq InventoryData.jcell_INVENTORY nil) (setq InventoryData.jcell_INVENTORY "INVENTORY"))
  InventoryData.jcell_INVENTORY)
(defun InventoryData.jset_INVENTORY (value) (setq InventoryData.jcell_INVENTORY value))
(gv-define-simple-setter InventoryData.jstatic_INVENTORY InventoryData.jset_INVENTORY)

(defun InventoryData.jnew_0 ()
  (let ((this (make-instance 'InventoryData)))
    (InventoryData.jinit_0 this)
    this))

(defun InventoryData.jinit_0 (this)
  this)


(JR.classPackage "InventoryData" "org.allbinary.business.user.commerce.inventory")

