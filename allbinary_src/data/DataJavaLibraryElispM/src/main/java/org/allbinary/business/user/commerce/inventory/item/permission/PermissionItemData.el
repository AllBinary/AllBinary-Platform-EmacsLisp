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
;;;; package org.allbinary.business.user.commerce.inventory.item.permission

(defclass PermissionItemData (JObject)
  ())

(defvar PermissionItemData.jcell_WHO :jnone)
(defun PermissionItemData.jstatic_WHO ()
  (when (eq PermissionItemData.jcell_WHO :jnone) (setq PermissionItemData.jcell_WHO nil) (setq PermissionItemData.jcell_WHO "PERMISSIONSITEM_WHO"))
  PermissionItemData.jcell_WHO)
(defun PermissionItemData.jset_WHO (value) (setq PermissionItemData.jcell_WHO value))
(gv-define-simple-setter PermissionItemData.jstatic_WHO PermissionItemData.jset_WHO)

(defvar PermissionItemData.jcell_WHAT :jnone)
(defun PermissionItemData.jstatic_WHAT ()
  (when (eq PermissionItemData.jcell_WHAT :jnone) (setq PermissionItemData.jcell_WHAT nil) (setq PermissionItemData.jcell_WHAT "PERMISSIONSITEM_WHAT"))
  PermissionItemData.jcell_WHAT)
(defun PermissionItemData.jset_WHAT (value) (setq PermissionItemData.jcell_WHAT value))
(gv-define-simple-setter PermissionItemData.jstatic_WHAT PermissionItemData.jset_WHAT)

(defvar PermissionItemData.jcell_TYPE :jnone)
(defun PermissionItemData.jstatic_TYPE ()
  (when (eq PermissionItemData.jcell_TYPE :jnone) (setq PermissionItemData.jcell_TYPE nil) (setq PermissionItemData.jcell_TYPE "PERMISSIONSITEM_TYPE"))
  PermissionItemData.jcell_TYPE)
(defun PermissionItemData.jset_TYPE (value) (setq PermissionItemData.jcell_TYPE value))
(gv-define-simple-setter PermissionItemData.jstatic_TYPE PermissionItemData.jset_TYPE)

(defvar PermissionItemData.jcell_START_TIME :jnone)
(defun PermissionItemData.jstatic_START_TIME ()
  (when (eq PermissionItemData.jcell_START_TIME :jnone) (setq PermissionItemData.jcell_START_TIME nil) (setq PermissionItemData.jcell_START_TIME "PERMISSIONSITEM_START_TIME"))
  PermissionItemData.jcell_START_TIME)
(defun PermissionItemData.jset_START_TIME (value) (setq PermissionItemData.jcell_START_TIME value))
(gv-define-simple-setter PermissionItemData.jstatic_START_TIME PermissionItemData.jset_START_TIME)

(defvar PermissionItemData.jcell_END_TIME :jnone)
(defun PermissionItemData.jstatic_END_TIME ()
  (when (eq PermissionItemData.jcell_END_TIME :jnone) (setq PermissionItemData.jcell_END_TIME nil) (setq PermissionItemData.jcell_END_TIME "PERMISSIONSITEM_END_TIME"))
  PermissionItemData.jcell_END_TIME)
(defun PermissionItemData.jset_END_TIME (value) (setq PermissionItemData.jcell_END_TIME value))
(gv-define-simple-setter PermissionItemData.jstatic_END_TIME PermissionItemData.jset_END_TIME)

(defvar PermissionItemData.jcell_REMOTE_ADDR :jnone)
(defun PermissionItemData.jstatic_REMOTE_ADDR ()
  (when (eq PermissionItemData.jcell_REMOTE_ADDR :jnone) (setq PermissionItemData.jcell_REMOTE_ADDR nil) (setq PermissionItemData.jcell_REMOTE_ADDR "PERMISSIONSITEM_REMOTE_ADDR"))
  PermissionItemData.jcell_REMOTE_ADDR)
(defun PermissionItemData.jset_REMOTE_ADDR (value) (setq PermissionItemData.jcell_REMOTE_ADDR value))
(gv-define-simple-setter PermissionItemData.jstatic_REMOTE_ADDR PermissionItemData.jset_REMOTE_ADDR)

(defun PermissionItemData.jnew_0 ()
  (let ((this (make-instance 'PermissionItemData)))
    (PermissionItemData.jinit_0 this)
    this))

(defun PermissionItemData.jinit_0 (this)
  this)


(JR.classPackage "PermissionItemData" "org.allbinary.business.user.commerce.inventory.item.permission")

