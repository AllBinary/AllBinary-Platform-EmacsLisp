;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.opengles

(defclass EnableFacesShaderOpenGLProcessor (ObjectThreedOpenGLProcessor)
  ())

(defvar EnableFacesShaderOpenGLProcessor.jcell_instance :jnone)
(defun EnableFacesShaderOpenGLProcessor.jstatic_instance ()
  (when (eq EnableFacesShaderOpenGLProcessor.jcell_instance :jnone) (setq EnableFacesShaderOpenGLProcessor.jcell_instance nil) (setq EnableFacesShaderOpenGLProcessor.jcell_instance (EnableFacesShaderOpenGLProcessor.jnew_0)))
  EnableFacesShaderOpenGLProcessor.jcell_instance)
(defun EnableFacesShaderOpenGLProcessor.jset_instance (value) (setq EnableFacesShaderOpenGLProcessor.jcell_instance value))
(gv-define-simple-setter EnableFacesShaderOpenGLProcessor.jstatic_instance EnableFacesShaderOpenGLProcessor.jset_instance)

    
(defun EnableFacesShaderOpenGLProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (EnableFacesShaderOpenGLProcessor.jstatic_instance)))))

    
(defun EnableFacesShaderOpenGLProcessor.jnew_0 ()
  (let ((this (make-instance 'EnableFacesShaderOpenGLProcessor)))
    (EnableFacesShaderOpenGLProcessor.jinit_0 this)
    this))

(defun EnableFacesShaderOpenGLProcessor.jinit_0 (this)
  (JR.superInit "ObjectThreedOpenGLProcessor" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this EnableFacesShaderOpenGLProcessor) l_gl l_anyType)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "EnableFacesShaderOpenGLProcessor" "ObjectThreedOpenGLProcessor")


(JR.classPackage "EnableFacesShaderOpenGLProcessor" "org.allbinary.graphics.opengles")

