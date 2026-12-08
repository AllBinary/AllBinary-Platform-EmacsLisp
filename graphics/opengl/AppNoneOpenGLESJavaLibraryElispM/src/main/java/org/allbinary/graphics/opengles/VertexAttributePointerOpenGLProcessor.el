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
;;;; package org.allbinary.graphics.opengles

(defclass VertexAttributePointerOpenGLProcessor (ObjectThreedOpenGLProcessor)
  ())

(defvar VertexAttributePointerOpenGLProcessor.jcell_instance :jnone)
(defun VertexAttributePointerOpenGLProcessor.jstatic_instance ()
  (when (eq VertexAttributePointerOpenGLProcessor.jcell_instance :jnone) (setq VertexAttributePointerOpenGLProcessor.jcell_instance nil) (setq VertexAttributePointerOpenGLProcessor.jcell_instance (VertexAttributePointerOpenGLProcessor.jnew_0)))
  VertexAttributePointerOpenGLProcessor.jcell_instance)
(defun VertexAttributePointerOpenGLProcessor.jset_instance (value) (setq VertexAttributePointerOpenGLProcessor.jcell_instance value))
(gv-define-simple-setter VertexAttributePointerOpenGLProcessor.jstatic_instance VertexAttributePointerOpenGLProcessor.jset_instance)

    
(defun VertexAttributePointerOpenGLProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (VertexAttributePointerOpenGLProcessor.jstatic_instance)))))

    
(defun VertexAttributePointerOpenGLProcessor.jnew_0 ()
  (let ((this (make-instance 'VertexAttributePointerOpenGLProcessor)))
    (VertexAttributePointerOpenGLProcessor.jinit_0 this)
    this))

(defun VertexAttributePointerOpenGLProcessor.jinit_0 (this)
  (JR.superInit "ObjectThreedOpenGLProcessor" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this VertexAttributePointerOpenGLProcessor) l_gl l_anyType)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "VertexAttributePointerOpenGLProcessor" "ObjectThreedOpenGLProcessor")


(JR.classPackage "VertexAttributePointerOpenGLProcessor" "org.allbinary.graphics.opengles")

