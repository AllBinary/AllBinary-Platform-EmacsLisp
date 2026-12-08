;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package javax.microedition.lcdui

(defclass NullImage (JObject)
  ())

(defvar NullImage.jcell_NULL_IMAGE_ARRAY :jnone)
(defun NullImage.jstatic_NULL_IMAGE_ARRAY ()
  (when (eq NullImage.jcell_NULL_IMAGE_ARRAY :jnone) (setq NullImage.jcell_NULL_IMAGE_ARRAY nil) (setq NullImage.jcell_NULL_IMAGE_ARRAY (JR.newArray nil 0)))
  NullImage.jcell_NULL_IMAGE_ARRAY)
(defun NullImage.jset_NULL_IMAGE_ARRAY (value) (setq NullImage.jcell_NULL_IMAGE_ARRAY value))
(gv-define-simple-setter NullImage.jstatic_NULL_IMAGE_ARRAY NullImage.jset_NULL_IMAGE_ARRAY)

(defvar NullImage.jcell_NULL_IMAGE :jnone)
(defun NullImage.jstatic_NULL_IMAGE ()
  (when (eq NullImage.jcell_NULL_IMAGE :jnone) (setq NullImage.jcell_NULL_IMAGE nil) (setq NullImage.jcell_NULL_IMAGE (Image.jnew_0)))
  NullImage.jcell_NULL_IMAGE)
(defun NullImage.jset_NULL_IMAGE (value) (setq NullImage.jcell_NULL_IMAGE value))
(gv-define-simple-setter NullImage.jstatic_NULL_IMAGE NullImage.jset_NULL_IMAGE)

(defun NullImage.jnew_0 ()
  (let ((this (make-instance 'NullImage)))
    (NullImage.jinit_0 this)
    this))

(defun NullImage.jinit_0 (this)
  this)


(JR.classPackage "NullImage" "javax.microedition.lcdui")

