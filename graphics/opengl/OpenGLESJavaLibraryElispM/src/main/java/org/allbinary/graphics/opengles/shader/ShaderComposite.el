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

(defclass ShaderComposite (JObject)
  ((f_disableProgramShaderOpenGLProcessor :initform nil)
   (f_requiresOpenGLVersion :initform nil)
   (f_shaderArray :initform nil)
   (f_shaderInitializer :initform nil)
   (f_compositeShaderUpdater :initform nil)
   (f_modelViewProjection :initform nil)
   (f_colorOpenGLProcessor :initform nil)
   (f_vertexOpenGLProcessor :initform nil)
   (f_useProgramShaderOpenGLProcessor :initform nil)
   (f_shaderMatrixOpenGLProcessor :initform nil)
   (f_colorEnableVertexAttribArrayOpenGLProcessor :initform nil)
   (f_normalEnableVertexAttribArrayOpenGLProcessor :initform nil)
   (f_vertexEnableVertexAttribArrayOpenGLProcessor :initform nil)
   (f_textureEnableVertexAttribArrayOpenGLProcessor :initform nil)
   (f_colorDisableVertexAttribArrayOpenGLProcessor :initform nil)
   (f_normalDisableVertexAttribArrayOpenGLProcessor :initform nil)
   (f_vertexDisableVertexAttribArrayOpenGLProcessor :initform nil)
   (f_textureDisableVertexAttribArrayOpenGLProcessor :initform nil)
   (f_uniformLightPositionOpenGLProcessor :initform nil)
   (f_uniformLightColorOpenGLProcessor :initform nil)
   (f_uniformCameraPositionOpenGLProcessor :initform nil)
   (f_uniformTextureUnitOpenGLProcessor :initform nil)
   (f_programHandle :initform 0)))

    
(defun ShaderComposite.jnew_8 (l_requiresOpenGLVersion l_shaderArray l_compositeShaderUpdater l_shaderInitializer l_modelViewProjection l_colorOpenGLProcessor l_vertexOpenGLProcessor l_disableProgramShaderOpenGLProcessor)
  (let ((this (make-instance 'ShaderComposite)))
    (ShaderComposite.jinit_8 this l_requiresOpenGLVersion l_shaderArray l_compositeShaderUpdater l_shaderInitializer l_modelViewProjection l_colorOpenGLProcessor l_vertexOpenGLProcessor l_disableProgramShaderOpenGLProcessor)
    this))

(defun ShaderComposite.jinit_8 (this l_requiresOpenGLVersion l_shaderArray l_compositeShaderUpdater l_shaderInitializer l_modelViewProjection l_colorOpenGLProcessor l_vertexOpenGLProcessor l_disableProgramShaderOpenGLProcessor)
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_useProgramShaderOpenGLProcessor) (NullOpenGLProcessorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_shaderMatrixOpenGLProcessor) (NullOpenGLProcessorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_colorEnableVertexAttribArrayOpenGLProcessor) (NullOpenGLProcessorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_normalEnableVertexAttribArrayOpenGLProcessor) (NullOpenGLProcessorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_vertexEnableVertexAttribArrayOpenGLProcessor) (NullOpenGLProcessorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_textureEnableVertexAttribArrayOpenGLProcessor) (NullOpenGLProcessorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_colorDisableVertexAttribArrayOpenGLProcessor) (NullOpenGLProcessorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_normalDisableVertexAttribArrayOpenGLProcessor) (NullOpenGLProcessorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_vertexDisableVertexAttribArrayOpenGLProcessor) (NullOpenGLProcessorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_textureDisableVertexAttribArrayOpenGLProcessor) (NullOpenGLProcessorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_uniformLightPositionOpenGLProcessor) (NullOpenGLTextureProcessor.jm_getInstance_0))
    (setf (slot-value this 'f_uniformLightColorOpenGLProcessor) (NullOpenGLTextureProcessor.jm_getInstance_0))
    (setf (slot-value this 'f_uniformCameraPositionOpenGLProcessor) (NullOpenGLTextureProcessor.jm_getInstance_0))
    (setf (slot-value this 'f_uniformTextureUnitOpenGLProcessor) (NullOpenGLTextureProcessor.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_requiresOpenGLVersion) l_requiresOpenGLVersion)
        (setf (JR.lexicalField this 'f_shaderArray) l_shaderArray)
        (setf (JR.lexicalField this 'f_shaderInitializer) l_shaderInitializer)
        (setf (JR.lexicalField this 'f_compositeShaderUpdater) l_compositeShaderUpdater)
        (setf (JR.lexicalField this 'f_modelViewProjection) l_modelViewProjection)
        (setf (JR.lexicalField this 'f_colorOpenGLProcessor) l_colorOpenGLProcessor)
        (setf (JR.lexicalField this 'f_vertexOpenGLProcessor) l_vertexOpenGLProcessor)
        (setf (JR.lexicalField this 'f_disableProgramShaderOpenGLProcessor) l_disableProgramShaderOpenGLProcessor)))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this ShaderComposite) l_gl)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_programHandle) (jm_init_3 (JR.lexicalField this 'f_shaderInitializer) l_gl (JR.lexicalField this 'f_shaderArray) (slot-value (JR.lexicalField this 'f_compositeShaderUpdater) 'f_attributeArray))))))


(JR.classPackage "ShaderComposite" "org.allbinary.graphics.opengles.shader")

