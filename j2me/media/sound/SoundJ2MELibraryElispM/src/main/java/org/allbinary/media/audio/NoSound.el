;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass NoSound (Sound)
  ())

(defvar NoSound.jcell_instance :jnone)
(defun NoSound.jstatic_instance ()
  (when (eq NoSound.jcell_instance :jnone) (setq NoSound.jcell_instance nil) (setq NoSound.jcell_instance (NoSound.jnew_0)))
  NoSound.jcell_instance)
(defun NoSound.jset_instance (value) (setq NoSound.jcell_instance value))
(gv-define-simple-setter NoSound.jstatic_instance NoSound.jset_instance)

    
(defun NoSound.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NoSound.jstatic_instance)))))

    
(defun NoSound.jnew_0 ()
  (let ((this (make-instance 'NoSound)))
    (NoSound.jinit_0 this)
    this))

(defun NoSound.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Sound" 1 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) nil)
        (jm_setPlayerP_1 this (NoPlayer.jstatic_NO_PLAYER))))
  this)
(JR.inheritStatics "NoSound" "Sound")


(JR.classPackage "NoSound" "org.allbinary.media.audio")

