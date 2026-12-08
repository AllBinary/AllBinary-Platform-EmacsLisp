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

(defclass NullShaderComposite (ShaderComposite)
  ())

(defvar NullShaderComposite.jcell_instance :jnone)
(defun NullShaderComposite.jstatic_instance ()
  (when (eq NullShaderComposite.jcell_instance :jnone) (setq NullShaderComposite.jcell_instance nil) (setq NullShaderComposite.jcell_instance (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_opengles_shader_NullShaderComposite_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_gl) (let ((this janonSelf))
  (let ()
    (cl-block jreturn nil)))))) (JR.superInit "NullShaderComposite" 8 janon (slot-value (OpenGLCapabilities.jm_getInstance_0) 'f_VERSION_2_0) (vector (Shader.jnew_0) (Shader.jnew_0)) (CompositeShaderUpdater.jm_getInstance_0) (ShaderInitializer.jm_getInstance_0) (ModelViewProjection.jm_getInstance_0) (NullOpenGLProcessorFactory.jm_getInstance_0) (NullOpenGLProcessorFactory.jm_getInstance_0) (NullOpenGLProcessorFactory.jm_getInstance_0)) janon)))
  NullShaderComposite.jcell_instance)
(defun NullShaderComposite.jset_instance (value) (setq NullShaderComposite.jcell_instance value))
(gv-define-simple-setter NullShaderComposite.jstatic_instance NullShaderComposite.jset_instance)

    
(defun NullShaderComposite.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullShaderComposite.jstatic_instance)))))

    
(defun NullShaderComposite.jnew_8 (l_requiresOpenGLVersion l_shaderArray l_compositeShaderUpdater l_shaderInitializer l_modelViewProjection l_colorOpenGLProcessor l_vertexOpenGLProcessor l_disableProgramShaderOpenGLProcessor)
  (let ((this (make-instance 'NullShaderComposite)))
    (NullShaderComposite.jinit_8 this l_requiresOpenGLVersion l_shaderArray l_compositeShaderUpdater l_shaderInitializer l_modelViewProjection l_colorOpenGLProcessor l_vertexOpenGLProcessor l_disableProgramShaderOpenGLProcessor)
    this))

(defun NullShaderComposite.jinit_8 (this l_requiresOpenGLVersion l_shaderArray l_compositeShaderUpdater l_shaderInitializer l_modelViewProjection l_colorOpenGLProcessor l_vertexOpenGLProcessor l_disableProgramShaderOpenGLProcessor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ShaderComposite" 8 this l_requiresOpenGLVersion l_shaderArray l_compositeShaderUpdater l_shaderInitializer l_modelViewProjection l_colorOpenGLProcessor l_vertexOpenGLProcessor l_disableProgramShaderOpenGLProcessor) nil)
        (setf (JR.lexicalField this 'f_useProgramShaderOpenGLProcessor) (NullOpenGLProcessorFactory.jm_getInstance_0))))
  this)
(JR.inheritStatics "NullShaderComposite" "ShaderComposite")


(JR.classPackage "NullShaderComposite" "org.allbinary.graphics.opengles.shader")

(defclass JAnonymous_org_allbinary_graphics_opengles_shader_NullShaderComposite_1 (NullShaderComposite) ((jcallbacks :initform [])))
(JR.defmethod jm_init_1 ((this JAnonymous_org_allbinary_graphics_opengles_shader_NullShaderComposite_1) l_gl) (funcall (aref (slot-value this 'jcallbacks) 0) this l_gl))

