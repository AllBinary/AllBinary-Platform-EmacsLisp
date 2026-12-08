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

(defclass AbFileOutputStream (FileOutputStream)
  ())

    
(defun AbFileOutputStream.jm_createFromAbFile_1 (l_file)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFileOutputStream.jnew_2 (jm_getPath_0 l_file) nil)))))

    
(defun AbFileOutputStream.jm_createFromAbFileAppend_2 (l_file l_append)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFileOutputStream.jnew_2 (jm_getPath_0 l_file) l_append)))))

    
(defun AbFileOutputStream.jm_createFromFilePath_1 (l_name)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFileOutputStream.jnew_2 l_name nil)))))

    
(defun AbFileOutputStream.jm_createFromFilePathAppend_2 (l_name l_append)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFileOutputStream.jnew_2 l_name l_append)))))

    
(defun AbFileOutputStream.jnew_2 (l_name l_append)
  (let ((this (make-instance 'AbFileOutputStream)))
    (AbFileOutputStream.jinit_2 this l_name l_append)
    this))

(defun AbFileOutputStream.jinit_2 (this l_name l_append)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "FileOutputStream" 2 this l_name l_append) nil)))
  this)
(JR.inheritStatics "AbFileOutputStream" "FileOutputStream")


(JR.classPackage "AbFileOutputStream" "org.allbinary.logic.io")

