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
;;;; package org.allbinary.graphics

(defclass OpenGLBitmapConfig (JObject)
  ((f_bitmapConfig :initform nil)))

    
(defun OpenGLBitmapConfig.jnew_1 (l_bitmapConfig)
  (let ((this (make-instance 'OpenGLBitmapConfig)))
    (OpenGLBitmapConfig.jinit_1 this l_bitmapConfig)
    this))

(defun OpenGLBitmapConfig.jinit_1 (this l_bitmapConfig)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_bitmapConfig) l_bitmapConfig)))
  this)


(JR.classPackage "OpenGLBitmapConfig" "org.allbinary.graphics")

