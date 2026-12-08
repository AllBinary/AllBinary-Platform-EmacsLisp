;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2026 AllBinary 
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
;;;; package org.allbinary.util

(defclass ABHashtable (Hashtable)
  ())

    
(defun ABHashtable.jnew_1 (l_initialCapacity)
  (let ((this (make-instance 'ABHashtable)))
    (ABHashtable.jinit_1 this l_initialCapacity)
    this))

(defun ABHashtable.jinit_1 (this l_initialCapacity)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Hashtable" 1 this l_initialCapacity) nil)))
  this)

    
(defun ABHashtable.jnew_0 ()
  (let ((this (make-instance 'ABHashtable)))
    (ABHashtable.jinit_0 this)
    this))

(defun ABHashtable.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Hashtable" 0 this) nil)))
  this)
(JR.inheritStatics "ABHashtable" "Hashtable")


(JR.classPackage "ABHashtable" "org.allbinary.util")

