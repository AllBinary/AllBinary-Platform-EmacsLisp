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
;;;; package org.allbinary.util

(defclass BasicArrayListD (BasicArrayListS)
  ())

    
(defun BasicArrayListD.jnew_0 ()
  (let ((this (make-instance 'BasicArrayListD)))
    (BasicArrayListD.jinit_0 this)
    this))

(defun BasicArrayListD.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicArrayListS" 1 this 7) nil)))
  this)
(JR.inheritStatics "BasicArrayListD" "BasicArrayListS")


(JR.classPackage "BasicArrayListD" "org.allbinary.util")

