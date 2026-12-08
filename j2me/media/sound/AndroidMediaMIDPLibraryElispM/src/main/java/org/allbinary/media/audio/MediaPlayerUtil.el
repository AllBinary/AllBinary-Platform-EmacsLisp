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
;;;; package org.allbinary.media.audio

(defclass MediaPlayerUtil (JObject)
  ((f_logUtil :initform nil)))

(defvar MediaPlayerUtil.jcell_instance :jnone)
(defun MediaPlayerUtil.jstatic_instance ()
  (when (eq MediaPlayerUtil.jcell_instance :jnone) (setq MediaPlayerUtil.jcell_instance nil) (setq MediaPlayerUtil.jcell_instance (MediaPlayerUtil.jnew_0)))
  MediaPlayerUtil.jcell_instance)
(defun MediaPlayerUtil.jset_instance (value) (setq MediaPlayerUtil.jcell_instance value))
(gv-define-simple-setter MediaPlayerUtil.jstatic_instance MediaPlayerUtil.jset_instance)

(defun MediaPlayerUtil.jnew_0 ()
  (let ((this (make-instance 'MediaPlayerUtil)))
    (MediaPlayerUtil.jinit_0 this)
    this))

(defun MediaPlayerUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(defun MediaPlayerUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MediaPlayerUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_waitForMediaPlayer_1) (cl-defgeneric jm_waitForMediaPlayer_1 (this p1)))
(cl-defmethod jm_waitForMediaPlayer_1 ((this MediaPlayerUtil) l_mediaPlayer)
  (let (l_MESSAGE l_METHOD_NAME l_index)
    (cl-block jreturn
        (setf l_MESSAGE "Not Stopped Waiting")
        (setf l_METHOD_NAME "wait")
        (setf l_index 0)
        (cl-block jbreak (while (and (jm_isPlaying_0 l_mediaPlayer) (< l_index 50))
                (cl-block jcontinue
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_MESSAGE this l_METHOD_NAME)
            (Thread.jm_sleep_1 100)
            (setf l_index (JR.i32 (+ l_index 1)))))))))


(JR.classPackage "MediaPlayerUtil" "org.allbinary.media.audio")

