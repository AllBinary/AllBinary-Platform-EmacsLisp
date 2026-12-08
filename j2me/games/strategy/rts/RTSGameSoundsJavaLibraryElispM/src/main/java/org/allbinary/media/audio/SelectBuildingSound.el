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

(defclass SelectBuildingSound (CompositeSound)
  ())

(defvar SelectBuildingSound.jcell_soundInterface :jnone)
(defun SelectBuildingSound.jstatic_soundInterface ()
  (when (eq SelectBuildingSound.jcell_soundInterface :jnone) (setq SelectBuildingSound.jcell_soundInterface nil) (setq SelectBuildingSound.jcell_soundInterface (SelectBuildingSound.jnew_0)))
  SelectBuildingSound.jcell_soundInterface)
(defun SelectBuildingSound.jset_soundInterface (value) (setq SelectBuildingSound.jcell_soundInterface value))
(gv-define-simple-setter SelectBuildingSound.jstatic_soundInterface SelectBuildingSound.jset_soundInterface)

    
(defun SelectBuildingSound.jnew_0 ()
  (let ((this (make-instance 'SelectBuildingSound)))
    (SelectBuildingSound.jinit_0 this)
    this))

(defun SelectBuildingSound.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/select_building.wav") nil)))
  this)

    
(defun SelectBuildingSound.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SelectBuildingSound.jstatic_soundInterface)))))
(JR.inheritStatics "SelectBuildingSound" "CompositeSound")


(JR.classPackage "SelectBuildingSound" "org.allbinary.media.audio")

