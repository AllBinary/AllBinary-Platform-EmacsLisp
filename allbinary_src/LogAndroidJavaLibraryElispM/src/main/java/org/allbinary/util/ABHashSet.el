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

(defclass ABHashSet (HashSet)
  ())

(defun ABHashSet.jnew_0 ()
  (let ((this (make-instance 'ABHashSet)))
    (ABHashSet.jinit_0 this)
    this))

(defun ABHashSet.jinit_0 (this)
  (JR.superInit "HashSet" 0 this)
  this)
(JR.inheritStatics "ABHashSet" "HashSet")


(JR.classPackage "ABHashSet" "org.allbinary.util")

