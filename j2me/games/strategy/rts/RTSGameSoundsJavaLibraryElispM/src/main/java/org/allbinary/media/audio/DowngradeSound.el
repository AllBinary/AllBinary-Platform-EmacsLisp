;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.audio

(defclass DowngradeSound (CompositeSound)
  ())

(defvar DowngradeSound.jcell_soundInterface :jnone)
(defun DowngradeSound.jstatic_soundInterface ()
  (when (eq DowngradeSound.jcell_soundInterface :jnone) (setq DowngradeSound.jcell_soundInterface nil) (setq DowngradeSound.jcell_soundInterface (DowngradeSound.jnew_0)))
  DowngradeSound.jcell_soundInterface)
(defun DowngradeSound.jset_soundInterface (value) (setq DowngradeSound.jcell_soundInterface value))
(gv-define-simple-setter DowngradeSound.jstatic_soundInterface DowngradeSound.jset_soundInterface)

    
(defun DowngradeSound.jnew_0 ()
  (let ((this (make-instance 'DowngradeSound)))
    (DowngradeSound.jinit_0 this)
    this))

(defun DowngradeSound.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/downgrade.wav") nil)))
  this)

    
(defun DowngradeSound.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DowngradeSound.jstatic_soundInterface)))))
(JR.inheritStatics "DowngradeSound" "CompositeSound")


(JR.classPackage "DowngradeSound" "org.allbinary.media.audio")

