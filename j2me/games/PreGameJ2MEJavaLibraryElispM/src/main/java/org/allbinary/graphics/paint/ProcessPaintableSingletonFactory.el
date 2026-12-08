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

(defclass ProcessPaintableSingletonFactory (JObject)
  ())

(defvar ProcessPaintableSingletonFactory.jcell_SINGLETON :jnone)
(defun ProcessPaintableSingletonFactory.jstatic_SINGLETON ()
  (when (eq ProcessPaintableSingletonFactory.jcell_SINGLETON :jnone) (setq ProcessPaintableSingletonFactory.jcell_SINGLETON nil) (setq ProcessPaintableSingletonFactory.jcell_SINGLETON (ProcessPaintable.jnew_0)))
  ProcessPaintableSingletonFactory.jcell_SINGLETON)
(defun ProcessPaintableSingletonFactory.jset_SINGLETON (value) (setq ProcessPaintableSingletonFactory.jcell_SINGLETON value))
(gv-define-simple-setter ProcessPaintableSingletonFactory.jstatic_SINGLETON ProcessPaintableSingletonFactory.jset_SINGLETON)

    
(defun ProcessPaintableSingletonFactory.jnew_0 ()
  (let ((this (make-instance 'ProcessPaintableSingletonFactory)))
    (ProcessPaintableSingletonFactory.jinit_0 this)
    this))

(defun ProcessPaintableSingletonFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ProcessPaintableSingletonFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ProcessPaintableSingletonFactory.jstatic_SINGLETON)))))


(JR.classPackage "ProcessPaintableSingletonFactory" "org.allbinary.graphics.paint")

