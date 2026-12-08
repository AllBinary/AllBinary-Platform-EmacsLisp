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

(defclass ABHashMap (HashMap)
  ())

(defun ABHashMap.jnew_0 ()
  (let ((this (make-instance 'ABHashMap)))
    (ABHashMap.jinit_0 this)
    this))

(defun ABHashMap.jinit_0 (this)
  (JR.superInit "HashMap" 0 this)
  this)
(JR.inheritStatics "ABHashMap" "HashMap")


(JR.classPackage "ABHashMap" "org.allbinary.util")

