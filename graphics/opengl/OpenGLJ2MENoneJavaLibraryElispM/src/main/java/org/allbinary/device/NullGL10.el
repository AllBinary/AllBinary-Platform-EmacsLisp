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
;;;; package org.allbinary.device

(defclass NullGL10 (JObject)
  ())

(JR.registerInterfaces (quote NullGL10) (quote (GL10 )))

(defvar NullGL10.jcell_NULL_GL10 :jnone)
(defun NullGL10.jstatic_NULL_GL10 ()
  (when (eq NullGL10.jcell_NULL_GL10 :jnone) (setq NullGL10.jcell_NULL_GL10 nil) (setq NullGL10.jcell_NULL_GL10 (NullGL10.jnew_0)))
  NullGL10.jcell_NULL_GL10)
(defun NullGL10.jset_NULL_GL10 (value) (setq NullGL10.jcell_NULL_GL10 value))
(gv-define-simple-setter NullGL10.jstatic_NULL_GL10 NullGL10.jset_NULL_GL10)

(defun NullGL10.jnew_0 ()
  (let ((this (make-instance 'NullGL10)))
    (NullGL10.jinit_0 this)
    this))

(defun NullGL10.jinit_0 (this)
  this)
(JR.inheritStatics "NullGL10" "GL10")


(JR.classPackage "NullGL10" "org.allbinary.device")

