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
;;;; package org.allbinary.thread

(defclass NullRunnable (ARunnable)
  ())

(defvar NullRunnable.jcell_instance :jnone)
(defun NullRunnable.jstatic_instance ()
  (when (eq NullRunnable.jcell_instance :jnone) (setq NullRunnable.jcell_instance nil) (setq NullRunnable.jcell_instance (NullRunnable.jnew_0)))
  NullRunnable.jcell_instance)
(defun NullRunnable.jset_instance (value) (setq NullRunnable.jcell_instance value))
(gv-define-simple-setter NullRunnable.jstatic_instance NullRunnable.jset_instance)

    
(defun NullRunnable.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullRunnable.jstatic_instance)))))

    
(defun NullRunnable.jnew_0 ()
  (let ((this (make-instance 'NullRunnable)))
    (NullRunnable.jinit_0 this)
    this))

(defun NullRunnable.jinit_0 (this)
  (JR.superInit "ARunnable" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)
(JR.inheritStatics "NullRunnable" "ARunnable")


(JR.classPackage "NullRunnable" "org.allbinary.thread")

