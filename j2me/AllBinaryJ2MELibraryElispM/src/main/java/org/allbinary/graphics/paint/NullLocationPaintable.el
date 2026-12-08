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

(defclass NullLocationPaintable (LocationPaintable)
  ())

(defvar NullLocationPaintable.jcell_instanceC :jnone)
(defun NullLocationPaintable.jstatic_instanceC ()
  (when (eq NullLocationPaintable.jcell_instanceC :jnone) (setq NullLocationPaintable.jcell_instanceC nil) (setq NullLocationPaintable.jcell_instanceC (NullLocationPaintable.jnew_0)))
  NullLocationPaintable.jcell_instanceC)
(defun NullLocationPaintable.jset_instanceC (value) (setq NullLocationPaintable.jcell_instanceC value))
(gv-define-simple-setter NullLocationPaintable.jstatic_instanceC NullLocationPaintable.jset_instanceC)

(defun NullLocationPaintable.jnew_0 ()
  (let ((this (make-instance 'NullLocationPaintable)))
    (NullLocationPaintable.jinit_0 this)
    this))

(defun NullLocationPaintable.jinit_0 (this)
  (JR.superInit "LocationPaintable" 0 this)
  this)

    
(defun NullLocationPaintable.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullLocationPaintable.jstatic_instanceC)))))
(JR.inheritStatics "NullLocationPaintable" "LocationPaintable")


(JR.classPackage "NullLocationPaintable" "org.allbinary.graphics.paint")

