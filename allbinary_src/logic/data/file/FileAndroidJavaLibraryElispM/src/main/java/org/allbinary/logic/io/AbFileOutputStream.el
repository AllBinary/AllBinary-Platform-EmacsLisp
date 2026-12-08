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

(defclass AbFileOutputStream (OutputStream)
  ((f_fileOutputStream :initform nil)))

    
(defun AbFileOutputStream.jm_createFromAbFile_1 (l_file)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFileOutputStream.jnew_1 (FileOutputStream.jnew_1 (AbFileNativeUtil.jm_get_1 l_file)))))))

    
(defun AbFileOutputStream.jm_createFromAbFileAppend_2 (l_file l_append)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFileOutputStream.jnew_1 (FileOutputStream.jnew_1 (jm_getPath_0 l_file)))))))

    
(defun AbFileOutputStream.jm_createFromFilePath_1 (l_name)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFileOutputStream.jnew_1 (FileOutputStream.jnew_1 l_name))))))

    
(defun AbFileOutputStream.jm_createFromFilePathAppend_2 (l_name l_append)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFileOutputStream.jnew_1 (FileOutputStream.jnew_1 l_name))))))

    
(defun AbFileOutputStream.jnew_1 (l_fileOutputStream)
  (let ((this (make-instance 'AbFileOutputStream)))
    (AbFileOutputStream.jinit_1 this l_fileOutputStream)
    this))

(defun AbFileOutputStream.jinit_1 (this l_fileOutputStream)
  (JR.superInit "OutputStream" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_fileOutputStream) l_fileOutputStream)))
  this)

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this AbFileOutputStream))
  (let ()
    (cl-block jreturn
        (jm_close_0 (JR.lexicalField this 'f_fileOutputStream)))))

    
(unless (fboundp 'jm_getChannel_0) (cl-defgeneric jm_getChannel_0 (this)))
(cl-defmethod jm_getChannel_0 ((this AbFileOutputStream))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getChannel_0 (JR.lexicalField this 'f_fileOutputStream))))))

    
(JR.defmethod jm_write_1 ((this AbFileOutputStream) l_buffer)
  (JR.overload (list
    (list (lambda ( l_buffer) 
  (let ()
    (cl-block jreturn
        (jm_write_1 (JR.lexicalField this 'f_fileOutputStream) l_buffer)))) (list "[B"))
    (list (lambda ( l_b) 
  (let ()
    (cl-block jreturn
        (jm_write_1 (JR.lexicalField this 'f_fileOutputStream) l_b)))) (list "I"))) l_buffer))

    
(unless (fboundp 'jm_write_3) (cl-defgeneric jm_write_3 (this p1 p2 p3)))
(cl-defmethod jm_write_3 ((this AbFileOutputStream) l_buffer l_offset l_count)
  (let ()
    (cl-block jreturn
        (jm_write_3 (JR.lexicalField this 'f_fileOutputStream) l_buffer l_offset l_count))))

    (JR.inheritStatics "AbFileOutputStream" "OutputStream")


(JR.classPackage "AbFileOutputStream" "org.allbinary.logic.io")

