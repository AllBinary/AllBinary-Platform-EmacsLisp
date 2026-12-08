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
;;;; package org.allbinary.input.automation.module.actions.script.condition.processors.output

(defclass ImageActionScriptOutputData (JObject)
  ())

(defvar ImageActionScriptOutputData.jcell_NAME :jnone)
(defun ImageActionScriptOutputData.jstatic_NAME ()
  (when (eq ImageActionScriptOutputData.jcell_NAME :jnone) (setq ImageActionScriptOutputData.jcell_NAME nil) (setq ImageActionScriptOutputData.jcell_NAME "IMAGE_ACTION_OUTPUT_NAME"))
  ImageActionScriptOutputData.jcell_NAME)
(defun ImageActionScriptOutputData.jset_NAME (value) (setq ImageActionScriptOutputData.jcell_NAME value))
(gv-define-simple-setter ImageActionScriptOutputData.jstatic_NAME ImageActionScriptOutputData.jset_NAME)

(defvar ImageActionScriptOutputData.jcell_SAVE :jnone)
(defun ImageActionScriptOutputData.jstatic_SAVE ()
  (when (eq ImageActionScriptOutputData.jcell_SAVE :jnone) (setq ImageActionScriptOutputData.jcell_SAVE nil) (setq ImageActionScriptOutputData.jcell_SAVE "SAVE_IMAGE_ACTION_OUTPUT_NAME"))
  ImageActionScriptOutputData.jcell_SAVE)
(defun ImageActionScriptOutputData.jset_SAVE (value) (setq ImageActionScriptOutputData.jcell_SAVE value))
(gv-define-simple-setter ImageActionScriptOutputData.jstatic_SAVE ImageActionScriptOutputData.jset_SAVE)

(defvar ImageActionScriptOutputData.jcell_DISPLAY :jnone)
(defun ImageActionScriptOutputData.jstatic_DISPLAY ()
  (when (eq ImageActionScriptOutputData.jcell_DISPLAY :jnone) (setq ImageActionScriptOutputData.jcell_DISPLAY nil) (setq ImageActionScriptOutputData.jcell_DISPLAY "DISPLAY_IMAGE_ACTION_OUTPUT_NAME"))
  ImageActionScriptOutputData.jcell_DISPLAY)
(defun ImageActionScriptOutputData.jset_DISPLAY (value) (setq ImageActionScriptOutputData.jcell_DISPLAY value))
(gv-define-simple-setter ImageActionScriptOutputData.jstatic_DISPLAY ImageActionScriptOutputData.jset_DISPLAY)

(defvar ImageActionScriptOutputData.jcell_TYPE :jnone)
(defun ImageActionScriptOutputData.jstatic_TYPE ()
  (when (eq ImageActionScriptOutputData.jcell_TYPE :jnone) (setq ImageActionScriptOutputData.jcell_TYPE nil) (setq ImageActionScriptOutputData.jcell_TYPE "TYPE_IMAGE_ACTION_OUTPUT_NAME"))
  ImageActionScriptOutputData.jcell_TYPE)
(defun ImageActionScriptOutputData.jset_TYPE (value) (setq ImageActionScriptOutputData.jcell_TYPE value))
(gv-define-simple-setter ImageActionScriptOutputData.jstatic_TYPE ImageActionScriptOutputData.jset_TYPE)

(defvar ImageActionScriptOutputData.jcell_TYPES :jnone)
(defun ImageActionScriptOutputData.jstatic_TYPES ()
  (when (eq ImageActionScriptOutputData.jcell_TYPES :jnone) (setq ImageActionScriptOutputData.jcell_TYPES nil) (setq ImageActionScriptOutputData.jcell_TYPES "TYPES_IMAGE_ACTION_OUTPUT_NAME"))
  ImageActionScriptOutputData.jcell_TYPES)
(defun ImageActionScriptOutputData.jset_TYPES (value) (setq ImageActionScriptOutputData.jcell_TYPES value))
(gv-define-simple-setter ImageActionScriptOutputData.jstatic_TYPES ImageActionScriptOutputData.jset_TYPES)

    
(defun ImageActionScriptOutputData.jnew_0 ()
  (let ((this (make-instance 'ImageActionScriptOutputData)))
    (ImageActionScriptOutputData.jinit_0 this)
    this))

(defun ImageActionScriptOutputData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "ImageActionScriptOutputData" "org.allbinary.input.automation.module.actions.script.condition.processors.output")

