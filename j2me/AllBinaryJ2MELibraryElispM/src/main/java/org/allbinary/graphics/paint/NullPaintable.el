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
;;;; package org.allbinary.graphics.paint

(defclass NullPaintable (Paintable)
  ())

(defvar NullPaintable.jcell_SINGLETON :jnone)
(defun NullPaintable.jstatic_SINGLETON ()
  (when (eq NullPaintable.jcell_SINGLETON :jnone) (setq NullPaintable.jcell_SINGLETON nil) (setq NullPaintable.jcell_SINGLETON (NullPaintable.jnew_0)))
  NullPaintable.jcell_SINGLETON)
(defun NullPaintable.jset_SINGLETON (value) (setq NullPaintable.jcell_SINGLETON value))
(gv-define-simple-setter NullPaintable.jstatic_SINGLETON NullPaintable.jset_SINGLETON)

    
(defun NullPaintable.jnew_0 ()
  (let ((this (make-instance 'NullPaintable)))
    (NullPaintable.jinit_0 this)
    this))

(defun NullPaintable.jinit_0 (this)
  (JR.superInit "Paintable" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun NullPaintable.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullPaintable.jstatic_SINGLETON)))))
(JR.inheritStatics "NullPaintable" "Paintable")


(JR.classPackage "NullPaintable" "org.allbinary.graphics.paint")

