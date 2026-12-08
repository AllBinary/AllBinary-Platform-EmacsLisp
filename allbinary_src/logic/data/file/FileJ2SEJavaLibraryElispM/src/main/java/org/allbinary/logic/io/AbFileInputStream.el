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

(defclass AbFileInputStream (FileInputStream)
  ())

    
(defun AbFileInputStream.jnew_1 (l_name)
  (let ((this (make-instance 'AbFileInputStream)))
    (AbFileInputStream.jinit_1 this l_name)
    this))

(defun AbFileInputStream.jinit_1 (this l_name)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "FileInputStream" 1 this l_name) nil)))
  this)

    
(defun AbFileInputStream.jm_createFromAbFile_1 (l_file)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFileInputStream.jnew_1 (jm_getPath_0 (AbFileNativeUtil.jm_get_1 l_file)))))))

    
(defun AbFileInputStream.jm_createFromFile_1 (l_file)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFileInputStream.jnew_1 (jm_getPath_0 l_file))))))
(JR.inheritStatics "AbFileInputStream" "FileInputStream")


(JR.classPackage "AbFileInputStream" "org.allbinary.logic.io")

