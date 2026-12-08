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

;Use 8hz16bitmono for most J2ME
(defclass GameBeginSound (CompositeSound)
  ())

(defvar GameBeginSound.jcell_soundInterface :jnone)
(defun GameBeginSound.jstatic_soundInterface ()
  (when (eq GameBeginSound.jcell_soundInterface :jnone) (setq GameBeginSound.jcell_soundInterface nil) (setq GameBeginSound.jcell_soundInterface (GameBeginSound.jnew_0)))
  GameBeginSound.jcell_soundInterface)
(defun GameBeginSound.jset_soundInterface (value) (setq GameBeginSound.jcell_soundInterface value))
(gv-define-simple-setter GameBeginSound.jstatic_soundInterface GameBeginSound.jset_soundInterface)

    
(defun GameBeginSound.jnew_0 ()
  (let ((this (make-instance 'GameBeginSound)))
    (GameBeginSound.jinit_0 this)
    this))

(defun GameBeginSound.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/begin.wav") nil)))
  this)

    
(defun GameBeginSound.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameBeginSound.jstatic_soundInterface)))))
(JR.inheritStatics "GameBeginSound" "CompositeSound")


(JR.classPackage "GameBeginSound" "org.allbinary.media.audio")

