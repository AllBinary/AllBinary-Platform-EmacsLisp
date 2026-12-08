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
;;;; package org.allbinary.media.audio

(defclass NullJ2SEControl (Control)
  ())

    
(defun NullJ2SEControl.jnew_1 (l_type)
  (let ((this (make-instance 'NullJ2SEControl)))
    (NullJ2SEControl.jinit_1 this l_type)
    this))

(defun NullJ2SEControl.jinit_1 (this l_type)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Control" 1 this l_type) nil)))
  this)
(JR.inheritStatics "NullJ2SEControl" "Control")


(JR.classPackage "NullJ2SEControl" "org.allbinary.media.audio")

