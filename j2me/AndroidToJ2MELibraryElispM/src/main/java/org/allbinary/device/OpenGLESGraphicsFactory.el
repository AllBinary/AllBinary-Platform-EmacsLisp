;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.device

(defclass OpenGLESGraphicsFactory (JObject)
  ())

(defun OpenGLESGraphicsFactory.jnew_0 ()
  (let ((this (make-instance 'OpenGLESGraphicsFactory)))
    (OpenGLESGraphicsFactory.jinit_0 this)
    this))

(defun OpenGLESGraphicsFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getOpenGLESGraphicsInstance_0) (cl-defgeneric jm_getOpenGLESGraphicsInstance_0 (this)))
(cl-defmethod jm_getOpenGLESGraphicsInstance_0 ((this OpenGLESGraphicsFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLESNullGraphicsFactory.jm_getInstance_0)))))


(JR.classPackage "OpenGLESGraphicsFactory" "org.allbinary.device")

