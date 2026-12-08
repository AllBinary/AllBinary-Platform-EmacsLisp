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
;;;; package org.allbinary.ag.weapon.media.audio

(defclass DropWeaponSound (CompositeSound)
  ())

(defvar DropWeaponSound.jcell_soundInterface :jnone)
(defun DropWeaponSound.jstatic_soundInterface ()
  (when (eq DropWeaponSound.jcell_soundInterface :jnone) (setq DropWeaponSound.jcell_soundInterface nil) (setq DropWeaponSound.jcell_soundInterface (DropWeaponSound.jnew_0)))
  DropWeaponSound.jcell_soundInterface)
(defun DropWeaponSound.jset_soundInterface (value) (setq DropWeaponSound.jcell_soundInterface value))
(gv-define-simple-setter DropWeaponSound.jstatic_soundInterface DropWeaponSound.jset_soundInterface)

    
(defun DropWeaponSound.jnew_0 ()
  (let ((this (make-instance 'DropWeaponSound)))
    (DropWeaponSound.jinit_0 this)
    this))

(defun DropWeaponSound.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/mine.wav") nil)))
  this)

    
(defun DropWeaponSound.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DropWeaponSound.jstatic_soundInterface)))))
(JR.inheritStatics "DropWeaponSound" "CompositeSound")


(JR.classPackage "DropWeaponSound" "org.allbinary.ag.weapon.media.audio")

