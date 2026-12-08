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

(defclass NoPlayer (BasicPlayer)
  ())

(defvar NoPlayer.jcell_NO_PLAYER :jnone)
(defun NoPlayer.jstatic_NO_PLAYER ()
  (when (eq NoPlayer.jcell_NO_PLAYER :jnone) (setq NoPlayer.jcell_NO_PLAYER nil) (setq NoPlayer.jcell_NO_PLAYER (NoPlayer.jnew_0)))
  NoPlayer.jcell_NO_PLAYER)
(defun NoPlayer.jset_NO_PLAYER (value) (setq NoPlayer.jcell_NO_PLAYER value))
(gv-define-simple-setter NoPlayer.jstatic_NO_PLAYER NoPlayer.jset_NO_PLAYER)

    
(defun NoPlayer.jnew_0 ()
  (let ((this (make-instance 'NoPlayer)))
    (NoPlayer.jinit_0 this)
    this))

(defun NoPlayer.jinit_0 (this)
  (JR.superInit "BasicPlayer" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this NoPlayer))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getContentType_0) (cl-defgeneric jm_getContentType_0 (this)))
(cl-defmethod jm_getContentType_0 ((this NoPlayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING)))))

    
(unless (fboundp 'jm_getControl_1) (cl-defgeneric jm_getControl_1 (this p1)))
(cl-defmethod jm_getControl_1 ((this NoPlayer) l_controlType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullControl.jnew_0)))))

    
(unless (fboundp 'jm_getControls_0) (cl-defgeneric jm_getControls_0 (this)))
(cl-defmethod jm_getControls_0 ((this NoPlayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.newArray nil 0)))))
(JR.inheritStatics "NoPlayer" "BasicPlayer")


(JR.classPackage "NoPlayer" "org.allbinary.media.audio")

