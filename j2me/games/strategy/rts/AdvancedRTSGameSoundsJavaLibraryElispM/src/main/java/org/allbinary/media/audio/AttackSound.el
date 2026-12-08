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

(defclass AttackSound (CompositeSound)
  ())

(defvar AttackSound.jcell_soundInterface :jnone)
(defun AttackSound.jstatic_soundInterface ()
  (when (eq AttackSound.jcell_soundInterface :jnone) (setq AttackSound.jcell_soundInterface nil) (setq AttackSound.jcell_soundInterface (AttackSound.jnew_0)))
  AttackSound.jcell_soundInterface)
(defun AttackSound.jset_soundInterface (value) (setq AttackSound.jcell_soundInterface value))
(gv-define-simple-setter AttackSound.jstatic_soundInterface AttackSound.jset_soundInterface)

    
(defun AttackSound.jnew_0 ()
  (let ((this (make-instance 'AttackSound)))
    (AttackSound.jinit_0 this)
    this))

(defun AttackSound.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/attack.wav") nil)))
  this)

    
(defun AttackSound.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AttackSound.jstatic_soundInterface)))))
(JR.inheritStatics "AttackSound" "CompositeSound")


(JR.classPackage "AttackSound" "org.allbinary.media.audio")

