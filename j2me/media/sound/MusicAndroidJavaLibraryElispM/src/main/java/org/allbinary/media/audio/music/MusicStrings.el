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
;;;; package org.allbinary.media.audio.music

(defclass MusicStrings (JObject)
  ((f_SONG_EXTRA :initform nil)
   (f_LEFT_VOLUME :initform nil)
   (f_RIGHT_VOLUME :initform nil)))

(defvar MusicStrings.jcell_instance :jnone)
(defun MusicStrings.jstatic_instance ()
  (when (eq MusicStrings.jcell_instance :jnone) (setq MusicStrings.jcell_instance nil) (setq MusicStrings.jcell_instance (MusicStrings.jnew_0)))
  MusicStrings.jcell_instance)
(defun MusicStrings.jset_instance (value) (setq MusicStrings.jcell_instance value))
(gv-define-simple-setter MusicStrings.jstatic_instance MusicStrings.jset_instance)

(defun MusicStrings.jnew_0 ()
  (let ((this (make-instance 'MusicStrings)))
    (MusicStrings.jinit_0 this)
    this))

(defun MusicStrings.jinit_0 (this)
    (setf (slot-value this 'f_SONG_EXTRA) "SONG")
    (setf (slot-value this 'f_LEFT_VOLUME) "LEFT_VOLUME")
    (setf (slot-value this 'f_RIGHT_VOLUME) "RIGHT_VOLUME")
  this)

    
(defun MusicStrings.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MusicStrings.jstatic_instance)))))


(JR.classPackage "MusicStrings" "org.allbinary.media.audio.music")

