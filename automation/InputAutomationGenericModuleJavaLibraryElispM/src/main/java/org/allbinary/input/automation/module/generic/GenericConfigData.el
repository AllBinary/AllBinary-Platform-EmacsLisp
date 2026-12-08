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
;;;; package org.allbinary.input.automation.module.generic

(defclass GenericConfigData (JObject)
  ())

(defvar GenericConfigData.jcell_RELATIVE_PATH :jnone)
(defun GenericConfigData.jstatic_RELATIVE_PATH ()
  (when (eq GenericConfigData.jcell_RELATIVE_PATH :jnone) (setq GenericConfigData.jcell_RELATIVE_PATH nil) (setq GenericConfigData.jcell_RELATIVE_PATH "./"))
  GenericConfigData.jcell_RELATIVE_PATH)
(defun GenericConfigData.jset_RELATIVE_PATH (value) (setq GenericConfigData.jcell_RELATIVE_PATH value))
(gv-define-simple-setter GenericConfigData.jstatic_RELATIVE_PATH GenericConfigData.jset_RELATIVE_PATH)

(defvar GenericConfigData.jcell_CONFIG_PATH :jnone)
(defun GenericConfigData.jstatic_CONFIG_PATH ()
  (when (eq GenericConfigData.jcell_CONFIG_PATH :jnone) (setq GenericConfigData.jcell_CONFIG_PATH nil) (setq GenericConfigData.jcell_CONFIG_PATH "modules/configs/"))
  GenericConfigData.jcell_CONFIG_PATH)
(defun GenericConfigData.jset_CONFIG_PATH (value) (setq GenericConfigData.jcell_CONFIG_PATH value))
(gv-define-simple-setter GenericConfigData.jstatic_CONFIG_PATH GenericConfigData.jset_CONFIG_PATH)

(defvar GenericConfigData.jcell_MODULE_RELATIVE_PATH :jnone)
(defun GenericConfigData.jstatic_MODULE_RELATIVE_PATH ()
  (when (eq GenericConfigData.jcell_MODULE_RELATIVE_PATH :jnone) (setq GenericConfigData.jcell_MODULE_RELATIVE_PATH nil) (setq GenericConfigData.jcell_MODULE_RELATIVE_PATH (JR.concat (JR.concat (GenericConfigData.jstatic_RELATIVE_PATH) (GenericConfigData.jstatic_CONFIG_PATH)) "allbinary/input/automation/module/")))
  GenericConfigData.jcell_MODULE_RELATIVE_PATH)
(defun GenericConfigData.jset_MODULE_RELATIVE_PATH (value) (setq GenericConfigData.jcell_MODULE_RELATIVE_PATH value))
(gv-define-simple-setter GenericConfigData.jstatic_MODULE_RELATIVE_PATH GenericConfigData.jset_MODULE_RELATIVE_PATH)

(defvar GenericConfigData.jcell_GAME_MODULE_RELATIVE_PATH :jnone)
(defun GenericConfigData.jstatic_GAME_MODULE_RELATIVE_PATH ()
  (when (eq GenericConfigData.jcell_GAME_MODULE_RELATIVE_PATH :jnone) (setq GenericConfigData.jcell_GAME_MODULE_RELATIVE_PATH nil) (setq GenericConfigData.jcell_GAME_MODULE_RELATIVE_PATH (JR.concat (GenericConfigData.jstatic_MODULE_RELATIVE_PATH) "game/")))
  GenericConfigData.jcell_GAME_MODULE_RELATIVE_PATH)
(defun GenericConfigData.jset_GAME_MODULE_RELATIVE_PATH (value) (setq GenericConfigData.jcell_GAME_MODULE_RELATIVE_PATH value))
(gv-define-simple-setter GenericConfigData.jstatic_GAME_MODULE_RELATIVE_PATH GenericConfigData.jset_GAME_MODULE_RELATIVE_PATH)

(defvar GenericConfigData.jcell_MMO_GAME_MODULE_RELATIVE_PATH :jnone)
(defun GenericConfigData.jstatic_MMO_GAME_MODULE_RELATIVE_PATH ()
  (when (eq GenericConfigData.jcell_MMO_GAME_MODULE_RELATIVE_PATH :jnone) (setq GenericConfigData.jcell_MMO_GAME_MODULE_RELATIVE_PATH nil) (setq GenericConfigData.jcell_MMO_GAME_MODULE_RELATIVE_PATH (JR.concat (GenericConfigData.jstatic_GAME_MODULE_RELATIVE_PATH) "mmog/")))
  GenericConfigData.jcell_MMO_GAME_MODULE_RELATIVE_PATH)
(defun GenericConfigData.jset_MMO_GAME_MODULE_RELATIVE_PATH (value) (setq GenericConfigData.jcell_MMO_GAME_MODULE_RELATIVE_PATH value))
(gv-define-simple-setter GenericConfigData.jstatic_MMO_GAME_MODULE_RELATIVE_PATH GenericConfigData.jset_MMO_GAME_MODULE_RELATIVE_PATH)

(defvar GenericConfigData.jcell_FREE_MMO_GAME_MODULE_RELATIVE_PATH :jnone)
(defun GenericConfigData.jstatic_FREE_MMO_GAME_MODULE_RELATIVE_PATH ()
  (when (eq GenericConfigData.jcell_FREE_MMO_GAME_MODULE_RELATIVE_PATH :jnone) (setq GenericConfigData.jcell_FREE_MMO_GAME_MODULE_RELATIVE_PATH nil) (setq GenericConfigData.jcell_FREE_MMO_GAME_MODULE_RELATIVE_PATH "free/"))
  GenericConfigData.jcell_FREE_MMO_GAME_MODULE_RELATIVE_PATH)
(defun GenericConfigData.jset_FREE_MMO_GAME_MODULE_RELATIVE_PATH (value) (setq GenericConfigData.jcell_FREE_MMO_GAME_MODULE_RELATIVE_PATH value))
(gv-define-simple-setter GenericConfigData.jstatic_FREE_MMO_GAME_MODULE_RELATIVE_PATH GenericConfigData.jset_FREE_MMO_GAME_MODULE_RELATIVE_PATH)

    
(defun GenericConfigData.jnew_0 ()
  (let ((this (make-instance 'GenericConfigData)))
    (GenericConfigData.jinit_0 this)
    this))

(defun GenericConfigData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "GenericConfigData" "org.allbinary.input.automation.module.generic")

