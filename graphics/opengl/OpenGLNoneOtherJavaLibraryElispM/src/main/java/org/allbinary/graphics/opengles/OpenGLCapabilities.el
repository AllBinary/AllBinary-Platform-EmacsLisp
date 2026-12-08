;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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

(defclass OpenGLCapabilities (JObject)
  ((f_CUSTOM_GL_SURFACE_VIEW :initform nil)
   (f_VERSION_1_0 :initform nil)
   (f_VERSION_1_1 :initform nil)
   (f_VERSION_2_0 :initform nil)
   (f_VERSION_3_0 :initform nil)
   (f_VERSION_3_1 :initform nil)
   (f_VERSION_3_2 :initform nil)
   (f_VERSION_HIGHER_THAN_EXISTS :initform nil)
   (f_glVersion :initform nil)
   (f_shaderVersion :initform 0)
   (f_glInstanceVersion :initform nil)
   (f_maxTextureSize :initform 0)))

(defvar OpenGLCapabilities.jcell_instance :jnone)
(defun OpenGLCapabilities.jstatic_instance ()
  (when (eq OpenGLCapabilities.jcell_instance :jnone) (setq OpenGLCapabilities.jcell_instance nil) (setq OpenGLCapabilities.jcell_instance (OpenGLCapabilities.jnew_0)))
  OpenGLCapabilities.jcell_instance)
(defun OpenGLCapabilities.jset_instance (value) (setq OpenGLCapabilities.jcell_instance value))
(gv-define-simple-setter OpenGLCapabilities.jstatic_instance OpenGLCapabilities.jset_instance)

    
(defun OpenGLCapabilities.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLCapabilities.jstatic_instance)))))

    
(defun OpenGLCapabilities.jnew_0 ()
  (let ((this (make-instance 'OpenGLCapabilities)))
    (OpenGLCapabilities.jinit_0 this)
    this))

(defun OpenGLCapabilities.jinit_0 (this)
    (setf (slot-value this 'f_CUSTOM_GL_SURFACE_VIEW) t)
    (setf (slot-value this 'f_VERSION_1_0) "1.0")
    (setf (slot-value this 'f_VERSION_1_1) "1.1")
    (setf (slot-value this 'f_VERSION_2_0) "2.0")
    (setf (slot-value this 'f_VERSION_3_0) "3.0")
    (setf (slot-value this 'f_VERSION_3_1) "3.1")
    (setf (slot-value this 'f_VERSION_3_2) "3.2")
    (setf (slot-value this 'f_VERSION_HIGHER_THAN_EXISTS) "999.999")
    (setf (slot-value this 'f_glVersion) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_shaderVersion) 0)
    (setf (slot-value this 'f_glInstanceVersion) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_maxTextureSize) 64)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_isInitialized_0) (cl-defgeneric jm_isInitialized_0 (this)))
(cl-defmethod jm_isInitialized_0 ((this OpenGLCapabilities))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_initCapabilities_1) (cl-defgeneric jm_initCapabilities_1 (this p1)))
(cl-defmethod jm_initCapabilities_1 ((this OpenGLCapabilities) l_gl)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isGlExtensionDrawTexture_0) (cl-defgeneric jm_isGlExtensionDrawTexture_0 (this)))
(cl-defmethod jm_isGlExtensionDrawTexture_0 ((this OpenGLCapabilities))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getGlVersion_0) (cl-defgeneric jm_getGlVersion_0 (this)))
(cl-defmethod jm_getGlVersion_0 ((this OpenGLCapabilities))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_glVersion)))))

    
(unless (fboundp 'jm_isVertexBufferObjectSupport_0) (cl-defgeneric jm_isVertexBufferObjectSupport_0 (this)))
(cl-defmethod jm_isVertexBufferObjectSupport_0 ((this OpenGLCapabilities))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isTextureSizeValid_1) (cl-defgeneric jm_isTextureSizeValid_1 (this p1)))
(cl-defmethod jm_isTextureSizeValid_1 ((this OpenGLCapabilities) l_widthAndHeight)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))


(JR.classPackage "OpenGLCapabilities" "org.allbinary.graphics.opengles")

