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

(defclass AbFileLocalInputStream (AbFileInputStream)
  ())

    
(defun AbFileLocalInputStream.jnew_1 (l_file)
  (let ((this (make-instance 'AbFileLocalInputStream)))
    (AbFileLocalInputStream.jinit_1 this l_file)
    this))

(defun AbFileLocalInputStream.jinit_1 (this l_file)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbFileInputStream" 1 this (jm_getPath_0 (AbFileNativeUtil.jm_get_1 l_file))) nil)))
  this)
(JR.inheritStatics "AbFileLocalInputStream" "AbFileInputStream")


(JR.classPackage "AbFileLocalInputStream" "org.allbinary.logic.io")

