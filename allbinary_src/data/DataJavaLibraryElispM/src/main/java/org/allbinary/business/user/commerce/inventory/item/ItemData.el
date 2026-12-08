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
;;;; package org.allbinary.business.user.commerce.inventory.item

(defclass ItemData (JObject)
  ())

(defvar ItemData.jcell_ITEM :jnone)
(defun ItemData.jstatic_ITEM ()
  (when (eq ItemData.jcell_ITEM :jnone) (setq ItemData.jcell_ITEM nil) (setq ItemData.jcell_ITEM "ITEM"))
  ItemData.jcell_ITEM)
(defun ItemData.jset_ITEM (value) (setq ItemData.jcell_ITEM value))
(gv-define-simple-setter ItemData.jstatic_ITEM ItemData.jset_ITEM)

(defun ItemData.jnew_0 ()
  (let ((this (make-instance 'ItemData)))
    (ItemData.jinit_0 this)
    this))

(defun ItemData.jinit_0 (this)
  this)


(JR.classPackage "ItemData" "org.allbinary.business.user.commerce.inventory.item")

