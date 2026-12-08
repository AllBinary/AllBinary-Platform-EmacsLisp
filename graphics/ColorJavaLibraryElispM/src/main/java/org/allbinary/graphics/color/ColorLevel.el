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
;;;; package org.allbinary.graphics.color

(defclass ColorLevel (JObject)
  ())

(defvar ColorLevel.jcell_COLOR_MASK :jnone)
(defun ColorLevel.jstatic_COLOR_MASK ()
  (when (eq ColorLevel.jcell_COLOR_MASK :jnone) (setq ColorLevel.jcell_COLOR_MASK 0) (setq ColorLevel.jcell_COLOR_MASK (JR.i32 #x00FFFFFF)))
  ColorLevel.jcell_COLOR_MASK)
(defun ColorLevel.jset_COLOR_MASK (value) (setq ColorLevel.jcell_COLOR_MASK value))
(gv-define-simple-setter ColorLevel.jstatic_COLOR_MASK ColorLevel.jset_COLOR_MASK)

(defvar ColorLevel.jcell_MIN :jnone)
(defun ColorLevel.jstatic_MIN ()
  (when (eq ColorLevel.jcell_MIN :jnone) (setq ColorLevel.jcell_MIN 0) (setq ColorLevel.jcell_MIN #x44))
  ColorLevel.jcell_MIN)
(defun ColorLevel.jset_MIN (value) (setq ColorLevel.jcell_MIN value))
(gv-define-simple-setter ColorLevel.jstatic_MIN ColorLevel.jset_MIN)

(defvar ColorLevel.jcell_AVG :jnone)
(defun ColorLevel.jstatic_AVG ()
  (when (eq ColorLevel.jcell_AVG :jnone) (setq ColorLevel.jcell_AVG 0) (setq ColorLevel.jcell_AVG #x77))
  ColorLevel.jcell_AVG)
(defun ColorLevel.jset_AVG (value) (setq ColorLevel.jcell_AVG value))
(gv-define-simple-setter ColorLevel.jstatic_AVG ColorLevel.jset_AVG)

(defvar ColorLevel.jcell_LIGHT :jnone)
(defun ColorLevel.jstatic_LIGHT ()
  (when (eq ColorLevel.jcell_LIGHT :jnone) (setq ColorLevel.jcell_LIGHT 0) (setq ColorLevel.jcell_LIGHT #xAA))
  ColorLevel.jcell_LIGHT)
(defun ColorLevel.jset_LIGHT (value) (setq ColorLevel.jcell_LIGHT value))
(gv-define-simple-setter ColorLevel.jstatic_LIGHT ColorLevel.jset_LIGHT)

(defvar ColorLevel.jcell_HIGH :jnone)
(defun ColorLevel.jstatic_HIGH ()
  (when (eq ColorLevel.jcell_HIGH :jnone) (setq ColorLevel.jcell_HIGH 0) (setq ColorLevel.jcell_HIGH #xEE))
  ColorLevel.jcell_HIGH)
(defun ColorLevel.jset_HIGH (value) (setq ColorLevel.jcell_HIGH value))
(gv-define-simple-setter ColorLevel.jstatic_HIGH ColorLevel.jset_HIGH)

    
(defun ColorLevel.jnew_0 ()
  (let ((this (make-instance 'ColorLevel)))
    (ColorLevel.jinit_0 this)
    this))

(defun ColorLevel.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "ColorLevel" "org.allbinary.graphics.color")

