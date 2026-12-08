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

(defclass NullOutputStream (OutputStream)
  ())

(defvar NullOutputStream.jcell_NULL_OUTPUT_STREAM :jnone)
(defun NullOutputStream.jstatic_NULL_OUTPUT_STREAM ()
  (when (eq NullOutputStream.jcell_NULL_OUTPUT_STREAM :jnone) (setq NullOutputStream.jcell_NULL_OUTPUT_STREAM nil) (setq NullOutputStream.jcell_NULL_OUTPUT_STREAM (NullOutputStream.jnew_0)))
  NullOutputStream.jcell_NULL_OUTPUT_STREAM)
(defun NullOutputStream.jset_NULL_OUTPUT_STREAM (value) (setq NullOutputStream.jcell_NULL_OUTPUT_STREAM value))
(gv-define-simple-setter NullOutputStream.jstatic_NULL_OUTPUT_STREAM NullOutputStream.jset_NULL_OUTPUT_STREAM)

(defun NullOutputStream.jnew_0 ()
  (let ((this (make-instance 'NullOutputStream)))
    (NullOutputStream.jinit_0 this)
    this))

(defun NullOutputStream.jinit_0 (this)
  (JR.superInit "OutputStream" 0 this)
  this)

    
(unless (fboundp 'jm_write_1) (cl-defgeneric jm_write_1 (this p1)))
(cl-defmethod jm_write_1 ((this NullOutputStream) l_b)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_write_3) (cl-defgeneric jm_write_3 (this p1 p2 p3)))
(cl-defmethod jm_write_3 ((this NullOutputStream) l_b l_off l_len)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this NullOutputStream))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullOutputStream" "OutputStream")


(JR.classPackage "NullOutputStream" "org.allbinary.logic.io")

