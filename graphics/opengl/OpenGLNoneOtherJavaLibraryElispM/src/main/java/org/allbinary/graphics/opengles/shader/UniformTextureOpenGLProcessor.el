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

(defclass UniformTextureOpenGLProcessor (OpenGLObject3dProcessor)
  ())

    
(defun UniformTextureOpenGLProcessor.jnew_2 (l_shaderComposite l_handleIndex)
  (let ((this (make-instance 'UniformTextureOpenGLProcessor)))
    (UniformTextureOpenGLProcessor.jinit_2 this l_shaderComposite l_handleIndex)
    this))

(defun UniformTextureOpenGLProcessor.jinit_2 (this l_shaderComposite l_handleIndex)
  (JR.superInit "OpenGLObject3dProcessor" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_3) (cl-defgeneric jm_process_3 (this p1 p2 p3)))
(cl-defmethod jm_process_3 ((this UniformTextureOpenGLProcessor) l_gl l_unused l_index)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "UniformTextureOpenGLProcessor" "OpenGLObject3dProcessor")


(JR.classPackage "UniformTextureOpenGLProcessor" "org.allbinary.graphics.opengles.shader")

