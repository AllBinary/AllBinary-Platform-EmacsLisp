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

(defclass TextureAttributePointerOpenGLProcessor (ObjectThreedOpenGLProcessor)
  ())

(defvar TextureAttributePointerOpenGLProcessor.jcell_instance :jnone)
(defun TextureAttributePointerOpenGLProcessor.jstatic_instance ()
  (when (eq TextureAttributePointerOpenGLProcessor.jcell_instance :jnone) (setq TextureAttributePointerOpenGLProcessor.jcell_instance nil) (setq TextureAttributePointerOpenGLProcessor.jcell_instance (TextureAttributePointerOpenGLProcessor.jnew_0)))
  TextureAttributePointerOpenGLProcessor.jcell_instance)
(defun TextureAttributePointerOpenGLProcessor.jset_instance (value) (setq TextureAttributePointerOpenGLProcessor.jcell_instance value))
(gv-define-simple-setter TextureAttributePointerOpenGLProcessor.jstatic_instance TextureAttributePointerOpenGLProcessor.jset_instance)

    
(defun TextureAttributePointerOpenGLProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TextureAttributePointerOpenGLProcessor.jstatic_instance)))))

    
(defun TextureAttributePointerOpenGLProcessor.jnew_0 ()
  (let ((this (make-instance 'TextureAttributePointerOpenGLProcessor)))
    (TextureAttributePointerOpenGLProcessor.jinit_0 this)
    this))

(defun TextureAttributePointerOpenGLProcessor.jinit_0 (this)
  (JR.superInit "ObjectThreedOpenGLProcessor" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this TextureAttributePointerOpenGLProcessor) l_gl l_anyType)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "TextureAttributePointerOpenGLProcessor" "ObjectThreedOpenGLProcessor")


(JR.classPackage "TextureAttributePointerOpenGLProcessor" "org.allbinary.graphics.opengles")

