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

(defclass OpenGLVersionValidator (JObject)
  ((f_EGL_CONTEXT_CLIENT_VERSION_VALUE :initform 0)))

(defvar OpenGLVersionValidator.jcell_instance :jnone)
(defun OpenGLVersionValidator.jstatic_instance ()
  (when (eq OpenGLVersionValidator.jcell_instance :jnone) (setq OpenGLVersionValidator.jcell_instance nil) (setq OpenGLVersionValidator.jcell_instance (OpenGLVersionValidator.jnew_0)))
  OpenGLVersionValidator.jcell_instance)
(defun OpenGLVersionValidator.jset_instance (value) (setq OpenGLVersionValidator.jcell_instance value))
(gv-define-simple-setter OpenGLVersionValidator.jstatic_instance OpenGLVersionValidator.jset_instance)

(defun OpenGLVersionValidator.jnew_0 ()
  (let ((this (make-instance 'OpenGLVersionValidator)))
    (OpenGLVersionValidator.jinit_0 this)
    this))

(defun OpenGLVersionValidator.jinit_0 (this)
    (setf (slot-value this 'f_EGL_CONTEXT_CLIENT_VERSION_VALUE) (JR.i32 (- 1)))
  this)

    
(defun OpenGLVersionValidator.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLVersionValidator.jstatic_instance)))))

    
(unless (fboundp 'jm_isGL31OrHigher_0) (cl-defgeneric jm_isGL31OrHigher_0 (this)))
(cl-defmethod jm_isGL31OrHigher_0 ((this OpenGLVersionValidator))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isAvailable_1) (cl-defgeneric jm_isAvailable_1 (this p1)))
(cl-defmethod jm_isAvailable_1 ((this OpenGLVersionValidator) l_glVersionRequired)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_setShaderComposite_2) (cl-defgeneric jm_setShaderComposite_2 (this p1 p2)))
(cl-defmethod jm_setShaderComposite_2 ((this OpenGLVersionValidator) l_shaderComposite l_anyType)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "OpenGLVersionValidator" "org.allbinary.graphics.opengles")

