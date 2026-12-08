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

(defclass TextureAttributePointerVBOOpenGLProcessor (ObjectThreedOpenGLProcessor)
  ())

(defvar TextureAttributePointerVBOOpenGLProcessor.jcell_instance :jnone)
(defun TextureAttributePointerVBOOpenGLProcessor.jstatic_instance ()
  (when (eq TextureAttributePointerVBOOpenGLProcessor.jcell_instance :jnone) (setq TextureAttributePointerVBOOpenGLProcessor.jcell_instance nil) (setq TextureAttributePointerVBOOpenGLProcessor.jcell_instance (TextureAttributePointerVBOOpenGLProcessor.jnew_0)))
  TextureAttributePointerVBOOpenGLProcessor.jcell_instance)
(defun TextureAttributePointerVBOOpenGLProcessor.jset_instance (value) (setq TextureAttributePointerVBOOpenGLProcessor.jcell_instance value))
(gv-define-simple-setter TextureAttributePointerVBOOpenGLProcessor.jstatic_instance TextureAttributePointerVBOOpenGLProcessor.jset_instance)

    
(defun TextureAttributePointerVBOOpenGLProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TextureAttributePointerVBOOpenGLProcessor.jstatic_instance)))))

    
(defun TextureAttributePointerVBOOpenGLProcessor.jnew_0 ()
  (let ((this (make-instance 'TextureAttributePointerVBOOpenGLProcessor)))
    (TextureAttributePointerVBOOpenGLProcessor.jinit_0 this)
    this))

(defun TextureAttributePointerVBOOpenGLProcessor.jinit_0 (this)
  (JR.superInit "ObjectThreedOpenGLProcessor" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this TextureAttributePointerVBOOpenGLProcessor) l_gl l_anyType)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "TextureAttributePointerVBOOpenGLProcessor" "ObjectThreedOpenGLProcessor")


(JR.classPackage "TextureAttributePointerVBOOpenGLProcessor" "org.allbinary.graphics.opengles.vbo")

