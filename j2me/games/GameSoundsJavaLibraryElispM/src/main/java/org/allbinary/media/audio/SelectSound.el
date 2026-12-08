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
(defclass SelectSound (CompositeSound)
  ())

(defvar SelectSound.jcell_soundInterface :jnone)
(defun SelectSound.jstatic_soundInterface ()
  (when (eq SelectSound.jcell_soundInterface :jnone) (setq SelectSound.jcell_soundInterface nil) (setq SelectSound.jcell_soundInterface (SelectSound.jnew_0)))
  SelectSound.jcell_soundInterface)
(defun SelectSound.jset_soundInterface (value) (setq SelectSound.jcell_soundInterface value))
(gv-define-simple-setter SelectSound.jstatic_soundInterface SelectSound.jset_soundInterface)

    
(defun SelectSound.jnew_0 ()
  (let ((this (make-instance 'SelectSound)))
    (SelectSound.jinit_0 this)
    this))

(defun SelectSound.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/select.wav") nil)))
  this)

    
(defun SelectSound.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SelectSound.jstatic_soundInterface)))))
(JR.inheritStatics "SelectSound" "CompositeSound")


(JR.classPackage "SelectSound" "org.allbinary.media.audio")

