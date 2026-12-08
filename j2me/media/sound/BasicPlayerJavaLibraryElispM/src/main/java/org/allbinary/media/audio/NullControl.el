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

(defclass NullControl (JObject)
  ())

(JR.registerInterfaces (quote NullControl) (quote (Control )))

(defun NullControl.jnew_0 ()
  (let ((this (make-instance 'NullControl)))
    (NullControl.jinit_0 this)
    this))

(defun NullControl.jinit_0 (this)
  this)
(JR.inheritStatics "NullControl" "Control")


(JR.classPackage "NullControl" "org.allbinary.media.audio")

