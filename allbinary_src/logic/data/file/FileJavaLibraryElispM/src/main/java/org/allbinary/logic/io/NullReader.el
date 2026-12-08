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

(defclass NullReader (Reader)
  ())

(defvar NullReader.jcell_NULL_READER :jnone)
(defun NullReader.jstatic_NULL_READER ()
  (when (eq NullReader.jcell_NULL_READER :jnone) (setq NullReader.jcell_NULL_READER nil) (setq NullReader.jcell_NULL_READER (NullReader.jnew_0)))
  NullReader.jcell_NULL_READER)
(defun NullReader.jset_NULL_READER (value) (setq NullReader.jcell_NULL_READER value))
(gv-define-simple-setter NullReader.jstatic_NULL_READER NullReader.jset_NULL_READER)

(defun NullReader.jnew_0 ()
  (let ((this (make-instance 'NullReader)))
    (NullReader.jinit_0 this)
    this))

(defun NullReader.jinit_0 (this)
  (JR.superInit "Reader" 0 this)
  this)

    
(unless (fboundp 'jm_read_0) (cl-defgeneric jm_read_0 (this)))
(cl-defmethod jm_read_0 ((this NullReader))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_read_3) (cl-defgeneric jm_read_3 (this p1 p2 p3)))
(cl-defmethod jm_read_3 ((this NullReader) l_cbuf l_off l_len)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_ready_0) (cl-defgeneric jm_ready_0 (this)))
(cl-defmethod jm_ready_0 ((this NullReader))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_skip_1) (cl-defgeneric jm_skip_1 (this p1)))
(cl-defmethod jm_skip_1 ((this NullReader) l_n)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this NullReader))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullReader" "Reader")


(JR.classPackage "NullReader" "org.allbinary.logic.io")

