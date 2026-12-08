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
;;;; package org.allbinary.logic.io

(defclass AbFileInputStream (InputStream)
  ((f_fileInputStream :initform nil)))

    
(defun AbFileInputStream.jnew_1 (l_fileInputStream)
  (let ((this (make-instance 'AbFileInputStream)))
    (AbFileInputStream.jinit_1 this l_fileInputStream)
    this))

(defun AbFileInputStream.jinit_1 (this l_fileInputStream)
  (JR.superInit "InputStream" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_fileInputStream) l_fileInputStream)))
  this)

    
(unless (fboundp 'jm_mark_1) (cl-defgeneric jm_mark_1 (this p1)))
(cl-defmethod jm_mark_1 ((this AbFileInputStream) l_readlimit)
  (let ()
    (cl-block jreturn
        (jm_mark_1 (JR.lexicalField this 'f_fileInputStream) l_readlimit))))

    
(unless (fboundp 'jm_markSupported_0) (cl-defgeneric jm_markSupported_0 (this)))
(cl-defmethod jm_markSupported_0 ((this AbFileInputStream))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_markSupported_0 (JR.lexicalField this 'f_fileInputStream))))))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this AbFileInputStream))
  (let ()
    (cl-block jreturn
        (jm_reset_0 (JR.lexicalField this 'f_fileInputStream)))))

    
(unless (fboundp 'jm_available_0) (cl-defgeneric jm_available_0 (this)))
(cl-defmethod jm_available_0 ((this AbFileInputStream))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_available_0 (JR.lexicalField this 'f_fileInputStream))))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this AbFileInputStream))
  (let ()
    (cl-block jreturn
        (jm_close_0 (JR.lexicalField this 'f_fileInputStream)))))

    
(unless (fboundp 'jm_getChannel_0) (cl-defgeneric jm_getChannel_0 (this)))
(cl-defmethod jm_getChannel_0 ((this AbFileInputStream))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getChannel_0 (JR.lexicalField this 'f_fileInputStream))))))

    
(unless (fboundp 'jm_read_0) (cl-defgeneric jm_read_0 (this)))
(cl-defmethod jm_read_0 ((this AbFileInputStream))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_read_0 (JR.lexicalField this 'f_fileInputStream))))))

    
(unless (fboundp 'jm_read_1) (cl-defgeneric jm_read_1 (this p1)))
(cl-defmethod jm_read_1 ((this AbFileInputStream) l_b)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_read_1 (JR.lexicalField this 'f_fileInputStream) l_b)))))

    
(unless (fboundp 'jm_read_3) (cl-defgeneric jm_read_3 (this p1 p2 p3)))
(cl-defmethod jm_read_3 ((this AbFileInputStream) l_buffer l_offset l_count)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_read_3 (JR.lexicalField this 'f_fileInputStream) l_buffer l_offset l_count)))))

    
(unless (fboundp 'jm_skip_1) (cl-defgeneric jm_skip_1 (this p1)))
(cl-defmethod jm_skip_1 ((this AbFileInputStream) l_n)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_skip_1 (JR.lexicalField this 'f_fileInputStream) l_n)))))
(JR.inheritStatics "AbFileInputStream" "InputStream")


(JR.classPackage "AbFileInputStream" "org.allbinary.logic.io")

