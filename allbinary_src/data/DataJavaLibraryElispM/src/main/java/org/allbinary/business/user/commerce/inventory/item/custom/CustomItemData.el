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
;;;; package org.allbinary.business.user.commerce.inventory.item.custom

(defclass CustomItemData (JObject)
  ())

(defvar CustomItemData.jcell_PACKAGE :jnone)
(defun CustomItemData.jstatic_PACKAGE ()
  (when (eq CustomItemData.jcell_PACKAGE :jnone) (setq CustomItemData.jcell_PACKAGE nil) (setq CustomItemData.jcell_PACKAGE "CUSTOMITEM_PACKAGE"))
  CustomItemData.jcell_PACKAGE)
(defun CustomItemData.jset_PACKAGE (value) (setq CustomItemData.jcell_PACKAGE value))
(gv-define-simple-setter CustomItemData.jstatic_PACKAGE CustomItemData.jset_PACKAGE)

(defun CustomItemData.jnew_0 ()
  (let ((this (make-instance 'CustomItemData)))
    (CustomItemData.jinit_0 this)
    this))

(defun CustomItemData.jinit_0 (this)
  this)


(JR.classPackage "CustomItemData" "org.allbinary.business.user.commerce.inventory.item.custom")

