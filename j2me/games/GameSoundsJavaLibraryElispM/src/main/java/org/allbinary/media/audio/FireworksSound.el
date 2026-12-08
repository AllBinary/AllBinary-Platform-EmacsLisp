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
(defclass FireworksSound (CompositeSound)
  ())

(defvar FireworksSound.jcell_soundInterface :jnone)
(defun FireworksSound.jstatic_soundInterface ()
  (when (eq FireworksSound.jcell_soundInterface :jnone) (setq FireworksSound.jcell_soundInterface nil) (setq FireworksSound.jcell_soundInterface (FireworksSound.jnew_0)))
  FireworksSound.jcell_soundInterface)
(defun FireworksSound.jset_soundInterface (value) (setq FireworksSound.jcell_soundInterface value))
(gv-define-simple-setter FireworksSound.jstatic_soundInterface FireworksSound.jset_soundInterface)

    
(defun FireworksSound.jnew_0 ()
  (let ((this (make-instance 'FireworksSound)))
    (FireworksSound.jinit_0 this)
    this))

(defun FireworksSound.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/fireworks.wav") nil)))
  this)

    
(defun FireworksSound.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FireworksSound.jstatic_soundInterface)))))
(JR.inheritStatics "FireworksSound" "CompositeSound")


(JR.classPackage "FireworksSound" "org.allbinary.media.audio")

