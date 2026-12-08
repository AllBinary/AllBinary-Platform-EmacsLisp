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

(defclass ExplosionBasicSound (CompositeSound)
  ())

(defvar ExplosionBasicSound.jcell_soundInterface :jnone)
(defun ExplosionBasicSound.jstatic_soundInterface ()
  (when (eq ExplosionBasicSound.jcell_soundInterface :jnone) (setq ExplosionBasicSound.jcell_soundInterface nil) (setq ExplosionBasicSound.jcell_soundInterface (ExplosionBasicSound.jnew_0)))
  ExplosionBasicSound.jcell_soundInterface)
(defun ExplosionBasicSound.jset_soundInterface (value) (setq ExplosionBasicSound.jcell_soundInterface value))
(gv-define-simple-setter ExplosionBasicSound.jstatic_soundInterface ExplosionBasicSound.jset_soundInterface)

    
(defun ExplosionBasicSound.jnew_0 ()
  (let ((this (make-instance 'ExplosionBasicSound)))
    (ExplosionBasicSound.jinit_0 this)
    this))

(defun ExplosionBasicSound.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/explosion.wav") nil)))
  this)

    
(defun ExplosionBasicSound.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ExplosionBasicSound.jstatic_soundInterface)))))
(JR.inheritStatics "ExplosionBasicSound" "CompositeSound")


(JR.classPackage "ExplosionBasicSound" "org.allbinary.ag.weapon.media.audio")

