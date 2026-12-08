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

(defclass NullOpenGLTextureProcessor (JObject)
  ())

(defvar NullOpenGLTextureProcessor.jcell_instance :jnone)
(defun NullOpenGLTextureProcessor.jstatic_instance ()
  (when (eq NullOpenGLTextureProcessor.jcell_instance :jnone) (setq NullOpenGLTextureProcessor.jcell_instance nil) (setq NullOpenGLTextureProcessor.jcell_instance (OpenGLObject3dProcessor.jnew_0)))
  NullOpenGLTextureProcessor.jcell_instance)
(defun NullOpenGLTextureProcessor.jset_instance (value) (setq NullOpenGLTextureProcessor.jcell_instance value))
(gv-define-simple-setter NullOpenGLTextureProcessor.jstatic_instance NullOpenGLTextureProcessor.jset_instance)

(defun NullOpenGLTextureProcessor.jnew_0 ()
  (let ((this (make-instance 'NullOpenGLTextureProcessor)))
    (NullOpenGLTextureProcessor.jinit_0 this)
    this))

(defun NullOpenGLTextureProcessor.jinit_0 (this)
  this)

    
(defun NullOpenGLTextureProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullOpenGLTextureProcessor.jstatic_instance)))))


(JR.classPackage "NullOpenGLTextureProcessor" "org.allbinary.graphics.opengles.shader")

