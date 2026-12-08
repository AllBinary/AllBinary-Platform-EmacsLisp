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
;;;; package org.allbinary.graphics.opengles.shader

(defclass ShaderManagerFactory (JObject)
  ())

(defvar ShaderManagerFactory.jcell_instance :jnone)
(defun ShaderManagerFactory.jstatic_instance ()
  (when (eq ShaderManagerFactory.jcell_instance :jnone) (setq ShaderManagerFactory.jcell_instance nil) (setq ShaderManagerFactory.jcell_instance (ShaderManagerFactory.jnew_0)))
  ShaderManagerFactory.jcell_instance)
(defun ShaderManagerFactory.jset_instance (value) (setq ShaderManagerFactory.jcell_instance value))
(gv-define-simple-setter ShaderManagerFactory.jstatic_instance ShaderManagerFactory.jset_instance)

(defun ShaderManagerFactory.jnew_0 ()
  (let ((this (make-instance 'ShaderManagerFactory)))
    (ShaderManagerFactory.jinit_0 this)
    this))

(defun ShaderManagerFactory.jinit_0 (this)
  this)

    
(defun ShaderManagerFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ShaderManagerFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_create_0) (cl-defgeneric jm_create_0 (this)))
(cl-defmethod jm_create_0 ((this ShaderManagerFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ShaderManager.jm_getInstance_0)))))


(JR.classPackage "ShaderManagerFactory" "org.allbinary.graphics.opengles.shader")

