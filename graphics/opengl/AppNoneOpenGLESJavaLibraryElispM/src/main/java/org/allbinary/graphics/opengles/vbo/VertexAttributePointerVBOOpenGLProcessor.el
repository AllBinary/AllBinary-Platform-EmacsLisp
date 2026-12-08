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
;;;; package org.allbinary.graphics.opengles.vbo

(defclass VertexAttributePointerVBOOpenGLProcessor (ObjectThreedOpenGLProcessor)
  ())

(defvar VertexAttributePointerVBOOpenGLProcessor.jcell_instance :jnone)
(defun VertexAttributePointerVBOOpenGLProcessor.jstatic_instance ()
  (when (eq VertexAttributePointerVBOOpenGLProcessor.jcell_instance :jnone) (setq VertexAttributePointerVBOOpenGLProcessor.jcell_instance nil) (setq VertexAttributePointerVBOOpenGLProcessor.jcell_instance (VertexAttributePointerVBOOpenGLProcessor.jnew_0)))
  VertexAttributePointerVBOOpenGLProcessor.jcell_instance)
(defun VertexAttributePointerVBOOpenGLProcessor.jset_instance (value) (setq VertexAttributePointerVBOOpenGLProcessor.jcell_instance value))
(gv-define-simple-setter VertexAttributePointerVBOOpenGLProcessor.jstatic_instance VertexAttributePointerVBOOpenGLProcessor.jset_instance)

    
(defun VertexAttributePointerVBOOpenGLProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (VertexAttributePointerVBOOpenGLProcessor.jstatic_instance)))))

    
(defun VertexAttributePointerVBOOpenGLProcessor.jnew_0 ()
  (let ((this (make-instance 'VertexAttributePointerVBOOpenGLProcessor)))
    (VertexAttributePointerVBOOpenGLProcessor.jinit_0 this)
    this))

(defun VertexAttributePointerVBOOpenGLProcessor.jinit_0 (this)
  (JR.superInit "ObjectThreedOpenGLProcessor" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this VertexAttributePointerVBOOpenGLProcessor) l_gl l_anyType)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "VertexAttributePointerVBOOpenGLProcessor" "ObjectThreedOpenGLProcessor")


(JR.classPackage "VertexAttributePointerVBOOpenGLProcessor" "org.allbinary.graphics.opengles.vbo")

