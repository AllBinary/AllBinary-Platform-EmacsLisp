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

(defclass PlatformShaderComposite (ShaderComposite)
  ())

    
(defun PlatformShaderComposite.jnew_7 (l_requiresOpenGLVersion l_shaderArray l_compositeShaderUpdater l_shaderInitializer l_modelViewProjection l_colorOpenGLProcessor l_vertexOpenGLProcessor)
  (let ((this (make-instance 'PlatformShaderComposite)))
    (PlatformShaderComposite.jinit_7 this l_requiresOpenGLVersion l_shaderArray l_compositeShaderUpdater l_shaderInitializer l_modelViewProjection l_colorOpenGLProcessor l_vertexOpenGLProcessor)
    this))

(defun PlatformShaderComposite.jinit_7 (this l_requiresOpenGLVersion l_shaderArray l_compositeShaderUpdater l_shaderInitializer l_modelViewProjection l_colorOpenGLProcessor l_vertexOpenGLProcessor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ShaderComposite" 8 this l_requiresOpenGLVersion l_shaderArray l_compositeShaderUpdater l_shaderInitializer l_modelViewProjection l_colorOpenGLProcessor l_vertexOpenGLProcessor (NullOpenGLProcessorFactory.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "PlatformShaderComposite" "ShaderComposite")


(JR.classPackage "PlatformShaderComposite" "org.allbinary.graphics.opengles.shader")

