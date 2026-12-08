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
;;;; package org.allbinary.android

(defclass NullAndroidCanvas (JObject)
  ())

(defvar NullAndroidCanvas.jcell_NULL_CANVAS :jnone)
(defun NullAndroidCanvas.jstatic_NULL_CANVAS ()
  (when (eq NullAndroidCanvas.jcell_NULL_CANVAS :jnone) (setq NullAndroidCanvas.jcell_NULL_CANVAS nil) (setq NullAndroidCanvas.jcell_NULL_CANVAS (Canvas.jnew_0)))
  NullAndroidCanvas.jcell_NULL_CANVAS)
(defun NullAndroidCanvas.jset_NULL_CANVAS (value) (setq NullAndroidCanvas.jcell_NULL_CANVAS value))
(gv-define-simple-setter NullAndroidCanvas.jstatic_NULL_CANVAS NullAndroidCanvas.jset_NULL_CANVAS)

(defvar NullAndroidCanvas.jcell_NULL_MEDIA_PLAYER :jnone)
(defun NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER ()
  (when (eq NullAndroidCanvas.jcell_NULL_MEDIA_PLAYER :jnone) (setq NullAndroidCanvas.jcell_NULL_MEDIA_PLAYER nil) (setq NullAndroidCanvas.jcell_NULL_MEDIA_PLAYER (MediaPlayer.jnew_0)))
  NullAndroidCanvas.jcell_NULL_MEDIA_PLAYER)
(defun NullAndroidCanvas.jset_NULL_MEDIA_PLAYER (value) (setq NullAndroidCanvas.jcell_NULL_MEDIA_PLAYER value))
(gv-define-simple-setter NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER NullAndroidCanvas.jset_NULL_MEDIA_PLAYER)

(defun NullAndroidCanvas.jnew_0 ()
  (let ((this (make-instance 'NullAndroidCanvas)))
    (NullAndroidCanvas.jinit_0 this)
    this))

(defun NullAndroidCanvas.jinit_0 (this)
  this)


(JR.classPackage "NullAndroidCanvas" "org.allbinary.android")

