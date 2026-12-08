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

(defclass WorkSound (CompositeSound)
  ())

(defvar WorkSound.jcell_soundInterface :jnone)
(defun WorkSound.jstatic_soundInterface ()
  (when (eq WorkSound.jcell_soundInterface :jnone) (setq WorkSound.jcell_soundInterface nil) (setq WorkSound.jcell_soundInterface (WorkSound.jnew_0)))
  WorkSound.jcell_soundInterface)
(defun WorkSound.jset_soundInterface (value) (setq WorkSound.jcell_soundInterface value))
(gv-define-simple-setter WorkSound.jstatic_soundInterface WorkSound.jset_soundInterface)

    
(defun WorkSound.jnew_0 ()
  (let ((this (make-instance 'WorkSound)))
    (WorkSound.jinit_0 this)
    this))

(defun WorkSound.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/work.wav") nil)))
  this)

    
(defun WorkSound.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WorkSound.jstatic_soundInterface)))))
(JR.inheritStatics "WorkSound" "CompositeSound")


(JR.classPackage "WorkSound" "org.allbinary.media.audio")

