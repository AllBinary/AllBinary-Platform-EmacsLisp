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

(defclass ErrorSound (CompositeSound)
  ())

(defvar ErrorSound.jcell_soundInterface :jnone)
(defun ErrorSound.jstatic_soundInterface ()
  (when (eq ErrorSound.jcell_soundInterface :jnone) (setq ErrorSound.jcell_soundInterface nil) (setq ErrorSound.jcell_soundInterface (ErrorSound.jnew_0)))
  ErrorSound.jcell_soundInterface)
(defun ErrorSound.jset_soundInterface (value) (setq ErrorSound.jcell_soundInterface value))
(gv-define-simple-setter ErrorSound.jstatic_soundInterface ErrorSound.jset_soundInterface)

    
(defun ErrorSound.jnew_0 ()
  (let ((this (make-instance 'ErrorSound)))
    (ErrorSound.jinit_0 this)
    this))

(defun ErrorSound.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/error.wav") nil)))
  this)

    
(defun ErrorSound.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ErrorSound.jstatic_soundInterface)))))
(JR.inheritStatics "ErrorSound" "CompositeSound")


(JR.classPackage "ErrorSound" "org.allbinary.media.audio")

