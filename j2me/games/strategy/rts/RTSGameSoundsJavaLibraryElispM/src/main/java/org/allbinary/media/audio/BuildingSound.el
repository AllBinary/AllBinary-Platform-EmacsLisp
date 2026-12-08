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

(defclass BuildingSound (CompositeSound)
  ())

(defvar BuildingSound.jcell_soundInterface :jnone)
(defun BuildingSound.jstatic_soundInterface ()
  (when (eq BuildingSound.jcell_soundInterface :jnone) (setq BuildingSound.jcell_soundInterface nil) (setq BuildingSound.jcell_soundInterface (BuildingSound.jnew_0)))
  BuildingSound.jcell_soundInterface)
(defun BuildingSound.jset_soundInterface (value) (setq BuildingSound.jcell_soundInterface value))
(gv-define-simple-setter BuildingSound.jstatic_soundInterface BuildingSound.jset_soundInterface)

    
(defun BuildingSound.jnew_0 ()
  (let ((this (make-instance 'BuildingSound)))
    (BuildingSound.jinit_0 this)
    this))

(defun BuildingSound.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/building.wav") nil)))
  this)

    
(defun BuildingSound.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BuildingSound.jstatic_soundInterface)))))
(JR.inheritStatics "BuildingSound" "CompositeSound")


(JR.classPackage "BuildingSound" "org.allbinary.media.audio")

