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
(defclass GameYouLoseSound (CompositeSound)
  ())

(defvar GameYouLoseSound.jcell_soundInterface :jnone)
(defun GameYouLoseSound.jstatic_soundInterface ()
  (when (eq GameYouLoseSound.jcell_soundInterface :jnone) (setq GameYouLoseSound.jcell_soundInterface nil) (setq GameYouLoseSound.jcell_soundInterface (GameYouLoseSound.jnew_0)))
  GameYouLoseSound.jcell_soundInterface)
(defun GameYouLoseSound.jset_soundInterface (value) (setq GameYouLoseSound.jcell_soundInterface value))
(gv-define-simple-setter GameYouLoseSound.jstatic_soundInterface GameYouLoseSound.jset_soundInterface)

    
(defun GameYouLoseSound.jnew_0 ()
  (let ((this (make-instance 'GameYouLoseSound)))
    (GameYouLoseSound.jinit_0 this)
    this))

(defun GameYouLoseSound.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/youlose.wav") nil)))
  this)

    
(defun GameYouLoseSound.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameYouLoseSound.jstatic_soundInterface)))))
(JR.inheritStatics "GameYouLoseSound" "CompositeSound")


(JR.classPackage "GameYouLoseSound" "org.allbinary.media.audio")

