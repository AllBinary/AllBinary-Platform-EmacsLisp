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
(defclass GameYouWinSound (CompositeSound)
  ())

(defvar GameYouWinSound.jcell_soundInterface :jnone)
(defun GameYouWinSound.jstatic_soundInterface ()
  (when (eq GameYouWinSound.jcell_soundInterface :jnone) (setq GameYouWinSound.jcell_soundInterface nil) (setq GameYouWinSound.jcell_soundInterface (GameYouWinSound.jnew_0)))
  GameYouWinSound.jcell_soundInterface)
(defun GameYouWinSound.jset_soundInterface (value) (setq GameYouWinSound.jcell_soundInterface value))
(gv-define-simple-setter GameYouWinSound.jstatic_soundInterface GameYouWinSound.jset_soundInterface)

    
(defun GameYouWinSound.jnew_0 ()
  (let ((this (make-instance 'GameYouWinSound)))
    (GameYouWinSound.jinit_0 this)
    this))

(defun GameYouWinSound.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/youwin.wav") nil)))
  this)

    
(defun GameYouWinSound.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameYouWinSound.jstatic_soundInterface)))))
(JR.inheritStatics "GameYouWinSound" "CompositeSound")


(JR.classPackage "GameYouWinSound" "org.allbinary.media.audio")

