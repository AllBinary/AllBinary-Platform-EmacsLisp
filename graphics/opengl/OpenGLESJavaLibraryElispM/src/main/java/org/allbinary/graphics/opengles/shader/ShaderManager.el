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

(defclass ShaderManager (JObject)
  ((f_commonStrings :initform nil)
   (f_LOAD_SHADER :initform nil)
   (f___VERSION__ :initform nil)
   (f_GL_VERTEX_SHADER :initform 0)
   (f_GL_FRAGMENT_SHADER :initform 0)))

(defvar ShaderManager.jcell_instance :jnone)
(defun ShaderManager.jstatic_instance ()
  (when (eq ShaderManager.jcell_instance :jnone) (setq ShaderManager.jcell_instance nil) (setq ShaderManager.jcell_instance (ShaderManager.jnew_2 (JR.i32 (- 1)) (JR.i32 (- 1)))))
  ShaderManager.jcell_instance)
(defun ShaderManager.jset_instance (value) (setq ShaderManager.jcell_instance value))
(gv-define-simple-setter ShaderManager.jstatic_instance ShaderManager.jset_instance)

    
(defun ShaderManager.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ShaderManager.jstatic_instance)))))

    
(defun ShaderManager.jnew_2 (l_GL_VERTEX_SHADER l_GL_FRAGMENT_SHADER)
  (let ((this (make-instance 'ShaderManager)))
    (ShaderManager.jinit_2 this l_GL_VERTEX_SHADER l_GL_FRAGMENT_SHADER)
    this))

(defun ShaderManager.jinit_2 (this l_GL_VERTEX_SHADER l_GL_FRAGMENT_SHADER)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_LOAD_SHADER) "loadShader")
    (setf (slot-value this 'f___VERSION__) "__VERSION__")
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_GL_VERTEX_SHADER) l_GL_VERTEX_SHADER)
        (setf (JR.lexicalField this 'f_GL_FRAGMENT_SHADER) l_GL_FRAGMENT_SHADER)))
  this)

    
(unless (fboundp 'jm_load_4) (cl-defgeneric jm_load_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_load_4 ((this ShaderManager) l_gl l_resource l_shaderAsStringArray l_shaderType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_loadShader_4) (cl-defgeneric jm_loadShader_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_loadShader_4 ((this ShaderManager) l_gl l_resource l_stringList l_shaderType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))


(JR.classPackage "ShaderManager" "org.allbinary.graphics.opengles.shader")

