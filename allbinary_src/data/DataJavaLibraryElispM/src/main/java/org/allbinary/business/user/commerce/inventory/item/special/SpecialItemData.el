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
;;;; package org.allbinary.business.user.commerce.inventory.item.special

(defclass SpecialItemData (JObject)
  ())

(defvar SpecialItemData.jcell_START_TIME :jnone)
(defun SpecialItemData.jstatic_START_TIME ()
  (when (eq SpecialItemData.jcell_START_TIME :jnone) (setq SpecialItemData.jcell_START_TIME nil) (setq SpecialItemData.jcell_START_TIME "SPECIALITEM_START_TIME"))
  SpecialItemData.jcell_START_TIME)
(defun SpecialItemData.jset_START_TIME (value) (setq SpecialItemData.jcell_START_TIME value))
(gv-define-simple-setter SpecialItemData.jstatic_START_TIME SpecialItemData.jset_START_TIME)

(defvar SpecialItemData.jcell_END_TIME :jnone)
(defun SpecialItemData.jstatic_END_TIME ()
  (when (eq SpecialItemData.jcell_END_TIME :jnone) (setq SpecialItemData.jcell_END_TIME nil) (setq SpecialItemData.jcell_END_TIME "SPECIALITEM_END_TIME"))
  SpecialItemData.jcell_END_TIME)
(defun SpecialItemData.jset_END_TIME (value) (setq SpecialItemData.jcell_END_TIME value))
(gv-define-simple-setter SpecialItemData.jstatic_END_TIME SpecialItemData.jset_END_TIME)

(defun SpecialItemData.jnew_0 ()
  (let ((this (make-instance 'SpecialItemData)))
    (SpecialItemData.jinit_0 this)
    this))

(defun SpecialItemData.jinit_0 (this)
  this)


(JR.classPackage "SpecialItemData" "org.allbinary.business.user.commerce.inventory.item.special")

