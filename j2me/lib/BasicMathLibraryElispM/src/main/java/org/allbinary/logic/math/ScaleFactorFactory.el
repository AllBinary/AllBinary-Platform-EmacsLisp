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
;;;; package org.allbinary.logic.math

(defclass ScaleFactorFactory (JObject)
  ((f_DEFAULT_SCALE_FACTOR :initform 0)
   (f_DEFAULT_SCALE_VALUE :initform 0)))

(defvar ScaleFactorFactory.jcell_instance :jnone)
(defun ScaleFactorFactory.jstatic_instance ()
  (when (eq ScaleFactorFactory.jcell_instance :jnone) (setq ScaleFactorFactory.jcell_instance nil) (setq ScaleFactorFactory.jcell_instance (ScaleFactorFactory.jnew_0)))
  ScaleFactorFactory.jcell_instance)
(defun ScaleFactorFactory.jset_instance (value) (setq ScaleFactorFactory.jcell_instance value))
(gv-define-simple-setter ScaleFactorFactory.jstatic_instance ScaleFactorFactory.jset_instance)

(defun ScaleFactorFactory.jnew_0 ()
  (let ((this (make-instance 'ScaleFactorFactory)))
    (ScaleFactorFactory.jinit_0 this)
    this))

(defun ScaleFactorFactory.jinit_0 (this)
    (setf (slot-value this 'f_DEFAULT_SCALE_FACTOR) 10)
    (setf (slot-value this 'f_DEFAULT_SCALE_VALUE) 1024)
  this)

    
(defun ScaleFactorFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ScaleFactorFactory.jstatic_instance)))))


(JR.classPackage "ScaleFactorFactory" "org.allbinary.logic.math")

