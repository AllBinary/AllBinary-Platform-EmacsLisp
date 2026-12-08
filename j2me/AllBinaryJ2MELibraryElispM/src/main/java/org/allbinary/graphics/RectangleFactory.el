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
;;;; package org.allbinary.graphics

(defclass RectangleFactory (JObject)
  ())

(defvar RectangleFactory.jcell_SINGLETON :jnone)
(defun RectangleFactory.jstatic_SINGLETON ()
  (when (eq RectangleFactory.jcell_SINGLETON :jnone) (setq RectangleFactory.jcell_SINGLETON nil) (setq RectangleFactory.jcell_SINGLETON (Rectangle.jnew_3 (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO) 0 0)))
  RectangleFactory.jcell_SINGLETON)
(defun RectangleFactory.jset_SINGLETON (value) (setq RectangleFactory.jcell_SINGLETON value))
(gv-define-simple-setter RectangleFactory.jstatic_SINGLETON RectangleFactory.jset_SINGLETON)

(defvar RectangleFactory.jcell_ARRAY_OF_ARRAYS :jnone)
(defun RectangleFactory.jstatic_ARRAY_OF_ARRAYS ()
  (when (eq RectangleFactory.jcell_ARRAY_OF_ARRAYS :jnone) (setq RectangleFactory.jcell_ARRAY_OF_ARRAYS nil) (setq RectangleFactory.jcell_ARRAY_OF_ARRAYS (JR.newArray nil 0 0)))
  RectangleFactory.jcell_ARRAY_OF_ARRAYS)
(defun RectangleFactory.jset_ARRAY_OF_ARRAYS (value) (setq RectangleFactory.jcell_ARRAY_OF_ARRAYS value))
(gv-define-simple-setter RectangleFactory.jstatic_ARRAY_OF_ARRAYS RectangleFactory.jset_ARRAY_OF_ARRAYS)

(defun RectangleFactory.jnew_0 ()
  (let ((this (make-instance 'RectangleFactory)))
    (RectangleFactory.jinit_0 this)
    this))

(defun RectangleFactory.jinit_0 (this)
  this)


(JR.classPackage "RectangleFactory" "org.allbinary.graphics")

