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

(defclass ABPriorityQueue (PriorityQueue)
  ())

(defun ABPriorityQueue.jnew_0 ()
  (let ((this (make-instance 'ABPriorityQueue)))
    (ABPriorityQueue.jinit_0 this)
    this))

(defun ABPriorityQueue.jinit_0 (this)
  (JR.superInit "PriorityQueue" 0 this)
  this)
(JR.inheritStatics "ABPriorityQueue" "PriorityQueue")


(JR.classPackage "ABPriorityQueue" "org.allbinary.util")

