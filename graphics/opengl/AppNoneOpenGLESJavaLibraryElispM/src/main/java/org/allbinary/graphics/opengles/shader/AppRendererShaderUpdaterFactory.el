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

(defclass AppRendererShaderUpdaterFactory (ShaderUpdater)
  ((f_NULL_SHADER_COMPOSITE_ARRAY :initform nil)
   (f_shaderCompositeArray :initform nil)
   (f_shaderOpenGLProcessorArray :initform nil)))

(defvar AppRendererShaderUpdaterFactory.jcell_instanceC :jnone)
(defun AppRendererShaderUpdaterFactory.jstatic_instanceC ()
  (when (eq AppRendererShaderUpdaterFactory.jcell_instanceC :jnone) (setq AppRendererShaderUpdaterFactory.jcell_instanceC nil) (setq AppRendererShaderUpdaterFactory.jcell_instanceC (AppRendererShaderUpdaterFactory.jnew_0)))
  AppRendererShaderUpdaterFactory.jcell_instanceC)
(defun AppRendererShaderUpdaterFactory.jset_instanceC (value) (setq AppRendererShaderUpdaterFactory.jcell_instanceC value))
(gv-define-simple-setter AppRendererShaderUpdaterFactory.jstatic_instanceC AppRendererShaderUpdaterFactory.jset_instanceC)

(defun AppRendererShaderUpdaterFactory.jnew_0 ()
  (let ((this (make-instance 'AppRendererShaderUpdaterFactory)))
    (AppRendererShaderUpdaterFactory.jinit_0 this)
    this))

(defun AppRendererShaderUpdaterFactory.jinit_0 (this)
  (JR.superInit "ShaderUpdater" 0 this)
    (setf (slot-value this 'f_NULL_SHADER_COMPOSITE_ARRAY) (JR.newArray nil 0))
    (setf (slot-value this 'f_shaderCompositeArray) (JR.lexicalField this 'f_NULL_SHADER_COMPOSITE_ARRAY))
    (setf (slot-value this 'f_shaderOpenGLProcessorArray) (JR.newArray nil 0))
  this)

    
(defun AppRendererShaderUpdaterFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AppRendererShaderUpdaterFactory.jstatic_instanceC)))))

    
(unless (fboundp 'jm_getTestShaders_0) (cl-defgeneric jm_getTestShaders_0 (this)))
(cl-defmethod jm_getTestShaders_0 ((this AppRendererShaderUpdaterFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_shaderOpenGLProcessorArray)))))

    
(unless (fboundp 'jm_setShaderComposite_1) (cl-defgeneric jm_setShaderComposite_1 (this p1)))
(cl-defmethod jm_setShaderComposite_1 ((this AppRendererShaderUpdaterFactory) l_object3d)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "AppRendererShaderUpdaterFactory" "ShaderUpdater")


(JR.classPackage "AppRendererShaderUpdaterFactory" "org.allbinary.graphics.opengles.shader")

