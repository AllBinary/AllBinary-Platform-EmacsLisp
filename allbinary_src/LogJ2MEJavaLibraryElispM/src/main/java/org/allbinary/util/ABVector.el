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

(defclass ABVector (Vector)
  ())

(defun ABVector.jnew_0 ()
  (let ((this (make-instance 'ABVector)))
    (ABVector.jinit_0 this)
    this))

(defun ABVector.jinit_0 (this)
  (JR.superInit "Vector" 0 this)
  this)
(JR.inheritStatics "ABVector" "Vector")


(JR.classPackage "ABVector" "org.allbinary.util")

