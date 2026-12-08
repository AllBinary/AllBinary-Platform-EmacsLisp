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

(defclass NullWriter (Writer)
  ())

(defvar NullWriter.jcell_NULL_WRITER :jnone)
(defun NullWriter.jstatic_NULL_WRITER ()
  (when (eq NullWriter.jcell_NULL_WRITER :jnone) (setq NullWriter.jcell_NULL_WRITER nil) (setq NullWriter.jcell_NULL_WRITER (NullWriter.jnew_0)))
  NullWriter.jcell_NULL_WRITER)
(defun NullWriter.jset_NULL_WRITER (value) (setq NullWriter.jcell_NULL_WRITER value))
(gv-define-simple-setter NullWriter.jstatic_NULL_WRITER NullWriter.jset_NULL_WRITER)

(defun NullWriter.jnew_0 ()
  (let ((this (make-instance 'NullWriter)))
    (NullWriter.jinit_0 this)
    this))

(defun NullWriter.jinit_0 (this)
  (JR.superInit "Writer" 0 this)
  this)

    
(JR.defmethod jm_write_1 ((this NullWriter) l_c)
  (JR.overload (list
    (list (lambda ( l_c) 
  (let ()
    (cl-block jreturn nil))) (list "I"))
    (list (lambda ( l_str) 
  (let ()
    (cl-block jreturn nil))) (list "S"))) l_c))

    
(JR.defmethod jm_write_3 ((this NullWriter) l_cbuf l_off l_len)
  (JR.overload (list
    (list (lambda ( l_cbuf l_off l_len) 
  (let ()
    (cl-block jreturn nil))) (list "[C" "I" "I"))
    (list (lambda ( l_str l_off l_len) 
  (let ()
    (cl-block jreturn nil))) (list "S" "I" "I"))) l_cbuf l_off l_len))

    
    
    
(unless (fboundp 'jm_flush_0) (cl-defgeneric jm_flush_0 (this)))
(cl-defmethod jm_flush_0 ((this NullWriter))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this NullWriter))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullWriter" "Writer")


(JR.classPackage "NullWriter" "org.allbinary.logic.io")

