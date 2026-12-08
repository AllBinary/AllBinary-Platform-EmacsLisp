;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.logic.io

(defclass NullCloseable (JObject)
  ())

(JR.registerInterfaces (quote NullCloseable) (quote (Closeable )))

(defvar NullCloseable.jcell_NULL_CLOSEABLE :jnone)
(defun NullCloseable.jstatic_NULL_CLOSEABLE ()
  (when (eq NullCloseable.jcell_NULL_CLOSEABLE :jnone) (setq NullCloseable.jcell_NULL_CLOSEABLE nil) (setq NullCloseable.jcell_NULL_CLOSEABLE (NullCloseable.jnew_0)))
  NullCloseable.jcell_NULL_CLOSEABLE)
(defun NullCloseable.jset_NULL_CLOSEABLE (value) (setq NullCloseable.jcell_NULL_CLOSEABLE value))
(gv-define-simple-setter NullCloseable.jstatic_NULL_CLOSEABLE NullCloseable.jset_NULL_CLOSEABLE)

(defun NullCloseable.jnew_0 ()
  (let ((this (make-instance 'NullCloseable)))
    (NullCloseable.jinit_0 this)
    this))

(defun NullCloseable.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this NullCloseable))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullCloseable" "Closeable")


(JR.classPackage "NullCloseable" "org.allbinary.logic.io")

