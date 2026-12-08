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

(defclass StatePaintableFactory (JObject)
  ())

(defvar StatePaintableFactory.jcell_instance :jnone)
(defun StatePaintableFactory.jstatic_instance ()
  (when (eq StatePaintableFactory.jcell_instance :jnone) (setq StatePaintableFactory.jcell_instance nil) (setq StatePaintableFactory.jcell_instance (StatePaintable.jnew_0)))
  StatePaintableFactory.jcell_instance)
(defun StatePaintableFactory.jset_instance (value) (setq StatePaintableFactory.jcell_instance value))
(gv-define-simple-setter StatePaintableFactory.jstatic_instance StatePaintableFactory.jset_instance)

(defun StatePaintableFactory.jnew_0 ()
  (let ((this (make-instance 'StatePaintableFactory)))
    (StatePaintableFactory.jinit_0 this)
    this))

(defun StatePaintableFactory.jinit_0 (this)
  this)

    
(defun StatePaintableFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StatePaintableFactory.jstatic_instance)))))


(JR.classPackage "StatePaintableFactory" "org.allbinary.graphics.paint")

