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
;;;; package org.allbinary.media.audio

(defclass NullAudioFormat (JObject)
  ())

(defvar NullAudioFormat.jcell_NULL_AUDIO_FORMAT :jnone)
(defun NullAudioFormat.jstatic_NULL_AUDIO_FORMAT ()
  (when (eq NullAudioFormat.jcell_NULL_AUDIO_FORMAT :jnone) (setq NullAudioFormat.jcell_NULL_AUDIO_FORMAT nil) (setq NullAudioFormat.jcell_NULL_AUDIO_FORMAT (AudioFormat.jnew_7 (slot-value (AudioFormat.jstatic_Encoding) 'f_PCM_UNSIGNED) 0.0 0 0 0 0.0 nil)))
  NullAudioFormat.jcell_NULL_AUDIO_FORMAT)
(defun NullAudioFormat.jset_NULL_AUDIO_FORMAT (value) (setq NullAudioFormat.jcell_NULL_AUDIO_FORMAT value))
(gv-define-simple-setter NullAudioFormat.jstatic_NULL_AUDIO_FORMAT NullAudioFormat.jset_NULL_AUDIO_FORMAT)

(defun NullAudioFormat.jnew_0 ()
  (let ((this (make-instance 'NullAudioFormat)))
    (NullAudioFormat.jinit_0 this)
    this))

(defun NullAudioFormat.jinit_0 (this)
  this)


(JR.classPackage "NullAudioFormat" "org.allbinary.media.audio")

