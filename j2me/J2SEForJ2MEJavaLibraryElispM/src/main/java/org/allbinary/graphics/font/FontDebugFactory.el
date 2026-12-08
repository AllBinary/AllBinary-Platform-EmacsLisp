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
;;;; package org.allbinary.graphics.font

(defclass FontDebugFactory (JObject)
  ())

(defvar FontDebugFactory.jcell_instance :jnone)
(defun FontDebugFactory.jstatic_instance ()
  (when (eq FontDebugFactory.jcell_instance :jnone) (setq FontDebugFactory.jcell_instance nil) (setq FontDebugFactory.jcell_instance (FontDebugFactory.jnew_0)))
  FontDebugFactory.jcell_instance)
(defun FontDebugFactory.jset_instance (value) (setq FontDebugFactory.jcell_instance value))
(gv-define-simple-setter FontDebugFactory.jstatic_instance FontDebugFactory.jset_instance)

(defun FontDebugFactory.jnew_0 ()
  (let ((this (make-instance 'FontDebugFactory)))
    (FontDebugFactory.jinit_0 this)
    this))

(defun FontDebugFactory.jinit_0 (this)
  this)

    
(defun FontDebugFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FontDebugFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_setFont_2) (cl-defgeneric jm_setFont_2 (this p1 p2)))
(cl-defmethod jm_setFont_2 ((this FontDebugFactory) l_font l_graphics)
  (let ()
    (cl-block jreturn
        (jm_setFont_1 l_graphics l_font))))


(JR.classPackage "FontDebugFactory" "org.allbinary.graphics.font")

