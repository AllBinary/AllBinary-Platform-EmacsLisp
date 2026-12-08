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

(defclass NullInitUpdatePaintable (InitUpdatePaintable)
  ())

(defvar NullInitUpdatePaintable.jcell_SINGLETON :jnone)
(defun NullInitUpdatePaintable.jstatic_SINGLETON ()
  (when (eq NullInitUpdatePaintable.jcell_SINGLETON :jnone) (setq NullInitUpdatePaintable.jcell_SINGLETON nil) (setq NullInitUpdatePaintable.jcell_SINGLETON (NullInitUpdatePaintable.jnew_0)))
  NullInitUpdatePaintable.jcell_SINGLETON)
(defun NullInitUpdatePaintable.jset_SINGLETON (value) (setq NullInitUpdatePaintable.jcell_SINGLETON value))
(gv-define-simple-setter NullInitUpdatePaintable.jstatic_SINGLETON NullInitUpdatePaintable.jset_SINGLETON)

    
(defun NullInitUpdatePaintable.jnew_0 ()
  (let ((this (make-instance 'NullInitUpdatePaintable)))
    (NullInitUpdatePaintable.jinit_0 this)
    this))

(defun NullInitUpdatePaintable.jinit_0 (this)
  (JR.superInit "InitUpdatePaintable" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun NullInitUpdatePaintable.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullInitUpdatePaintable.jstatic_SINGLETON)))))
(JR.inheritStatics "NullInitUpdatePaintable" "InitUpdatePaintable")


(JR.classPackage "NullInitUpdatePaintable" "org.allbinary.graphics.paint")

