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

(defclass AbDataInputStream (DataInputStream)
  ())

    
(defun AbDataInputStream.jnew_1 (l_out)
  (let ((this (make-instance 'AbDataInputStream)))
    (AbDataInputStream.jinit_1 this l_out)
    this))

(defun AbDataInputStream.jinit_1 (this l_out)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DataInputStream" 1 this l_out) nil)))
  this)
(JR.inheritStatics "AbDataInputStream" "DataInputStream")


(JR.classPackage "AbDataInputStream" "org.allbinary.logic.io")

