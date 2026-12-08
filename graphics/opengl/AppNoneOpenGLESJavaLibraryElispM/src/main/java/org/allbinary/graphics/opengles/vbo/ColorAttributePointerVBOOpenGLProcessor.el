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

(defclass ColorAttributePointerVBOOpenGLProcessor (ObjectThreedOpenGLProcessor)
  ())

(defvar ColorAttributePointerVBOOpenGLProcessor.jcell_instance :jnone)
(defun ColorAttributePointerVBOOpenGLProcessor.jstatic_instance ()
  (when (eq ColorAttributePointerVBOOpenGLProcessor.jcell_instance :jnone) (setq ColorAttributePointerVBOOpenGLProcessor.jcell_instance nil) (setq ColorAttributePointerVBOOpenGLProcessor.jcell_instance (ColorAttributePointerVBOOpenGLProcessor.jnew_0)))
  ColorAttributePointerVBOOpenGLProcessor.jcell_instance)
(defun ColorAttributePointerVBOOpenGLProcessor.jset_instance (value) (setq ColorAttributePointerVBOOpenGLProcessor.jcell_instance value))
(gv-define-simple-setter ColorAttributePointerVBOOpenGLProcessor.jstatic_instance ColorAttributePointerVBOOpenGLProcessor.jset_instance)

    
(defun ColorAttributePointerVBOOpenGLProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ColorAttributePointerVBOOpenGLProcessor.jstatic_instance)))))

    
(defun ColorAttributePointerVBOOpenGLProcessor.jnew_0 ()
  (let ((this (make-instance 'ColorAttributePointerVBOOpenGLProcessor)))
    (ColorAttributePointerVBOOpenGLProcessor.jinit_0 this)
    this))

(defun ColorAttributePointerVBOOpenGLProcessor.jinit_0 (this)
  (JR.superInit "ObjectThreedOpenGLProcessor" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this ColorAttributePointerVBOOpenGLProcessor) l_gl l_anyType)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "ColorAttributePointerVBOOpenGLProcessor" "ObjectThreedOpenGLProcessor")


(JR.classPackage "ColorAttributePointerVBOOpenGLProcessor" "org.allbinary.graphics.opengles.vbo")

