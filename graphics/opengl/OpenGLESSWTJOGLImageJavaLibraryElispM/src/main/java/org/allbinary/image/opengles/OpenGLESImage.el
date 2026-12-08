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
;;;; package org.allbinary.image.opengles

;OpenGLESSWTJOGLImageJavaLibrary
(defclass OpenGLESImage (Image)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_textureFactory :initform nil)
   (f_openGLBitmap :initform nil)
   (f_imageProcessor :initform nil)
   (f_openGLESImageTranslate :initform nil)
   (f_openGLESImageProperties :initform nil)))

(JR.registerInterfaces (quote OpenGLESImage) (quote (OpenGLSurfaceChangedInterface )))

(defvar OpenGLESImage.jcell_NULL_OPENGL_IMAGE :jnone)
(defun OpenGLESImage.jstatic_NULL_OPENGL_IMAGE ()
  (when (eq OpenGLESImage.jcell_NULL_OPENGL_IMAGE :jnone) (setq OpenGLESImage.jcell_NULL_OPENGL_IMAGE nil) (setq OpenGLESImage.jcell_NULL_OPENGL_IMAGE (OpenGLESImage.jnew_3 (NullImage.jstatic_NULL_IMAGE) (PlatformBitmapBaseFactory.jstatic_NULL_PLATFORM_BITMAP_BASE_FACTORY) (PlatformTextureBaseFactory.jstatic_NULL_PLATFORM_TEXTURE_BASE_FACTORY))))
  OpenGLESImage.jcell_NULL_OPENGL_IMAGE)
(defun OpenGLESImage.jset_NULL_OPENGL_IMAGE (value) (setq OpenGLESImage.jcell_NULL_OPENGL_IMAGE value))
(gv-define-simple-setter OpenGLESImage.jstatic_NULL_OPENGL_IMAGE OpenGLESImage.jset_NULL_OPENGL_IMAGE)

(defvar OpenGLESImage.jcell_texture2dList :jnone)
(defun OpenGLESImage.jstatic_texture2dList ()
  (when (eq OpenGLESImage.jcell_texture2dList :jnone) (setq OpenGLESImage.jcell_texture2dList nil) (setq OpenGLESImage.jcell_texture2dList (BasicArrayListD.jnew_0)))
  OpenGLESImage.jcell_texture2dList)
(defun OpenGLESImage.jset_texture2dList (value) (setq OpenGLESImage.jcell_texture2dList value))
(gv-define-simple-setter OpenGLESImage.jstatic_texture2dList OpenGLESImage.jset_texture2dList)

(defvar OpenGLESImage.jcell_TYPE :jnone)
(defun OpenGLESImage.jstatic_TYPE ()
  (when (eq OpenGLESImage.jcell_TYPE :jnone) (setq OpenGLESImage.jcell_TYPE 0) (setq OpenGLESImage.jcell_TYPE 4))
  OpenGLESImage.jcell_TYPE)
(defun OpenGLESImage.jset_TYPE (value) (setq OpenGLESImage.jcell_TYPE value))
(gv-define-simple-setter OpenGLESImage.jstatic_TYPE OpenGLESImage.jset_TYPE)

    
(defun OpenGLESImage.jnew_3 (l_image l_bitmapFactory l_textureFactory)
  (let ((this (make-instance 'OpenGLESImage)))
    (OpenGLESImage.jinit_3 this l_image l_bitmapFactory l_textureFactory)
    this))

(defun OpenGLESImage.jinit_3 (this l_image l_bitmapFactory l_textureFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Image" 2 this (jm_getName_0 l_image) (PostLoadImageProcessor.jstatic_NULL_POST_LOAD_IMAGE_PROCESSOR))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_imageProcessor) (OpenGLESImageProcessor.jm_getInstance_0))
    (setf (slot-value this 'f_openGLESImageTranslate) (OpenGLESImageTranslate.jm_getInstance_0))
    (setf (slot-value this 'f_openGLESImageProperties) (OpenGLESImageProperties.jnew_0)) nil)
        (setf (JR.lexicalField this 'f_openGLBitmap) (jm_createBitmap_1 l_bitmapFactory l_image))
        (setf (JR.lexicalField this 'f_textureFactory) l_textureFactory)
        (jm_init_1 (OpenGLImageCacheFactory.jm_getInstance_0) this)
        (setf (JR.lexicalField this 'f_platformImage) (OpenGLESPostLoadPlatformImage.jm_getInstance_0))))
  this)

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this OpenGLESImage))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (* (jm_getHeight_0 (JR.lexicalField this 'f_openGLBitmap)) (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_scaleY2)))))))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this OpenGLESImage))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (* (jm_getWidth_0 (JR.lexicalField this 'f_openGLBitmap)) (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_scaleX2)))))))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this OpenGLESImage) l_gl)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_initTexture_1) (cl-defgeneric jm_initTexture_1 (this p1)))
(cl-defmethod jm_initTexture_1 ((this OpenGLESImage) l_gl)
  (let (l_textures)
    (cl-block jreturn
        (if (not (jm_contains_1 (OpenGLESImage.jstatic_texture2dList) this))
            (progn
            (jm_add_1 (OpenGLESImage.jstatic_texture2dList) this)
            (setf l_textures (JR.tagArray "I" (JR.newArray 0 1)))
            (jm_glEnable_1 l_gl (GL10.jstatic_GL_TEXTURE_2D))
            (if (/= (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_textureID) (JR.i32 (- 1)))
                (progn
                (setf (aref l_textures 0) (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_textureID))
                (jm_glDeleteTextures_3 l_gl 1 l_textures 0)))
            (jm_glGenTextures_3 l_gl 1 l_textures 0)
            (setf (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_textureID) (aref l_textures 0))
            (jm_glBindTexture_2 l_gl (GL10.jstatic_GL_TEXTURE_2D) (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_textureID))
            (jm_glTexParameterf_3 l_gl (GL10.jstatic_GL_TEXTURE_2D) (GL10.jstatic_GL_TEXTURE_MIN_FILTER) (GL10.jstatic_GL_NEAREST))
            (jm_glTexParameterf_3 l_gl (GL10.jstatic_GL_TEXTURE_2D) (GL10.jstatic_GL_TEXTURE_WRAP_S) (GL10.jstatic_GL_CLAMP_TO_EDGE))
            (jm_glTexParameterf_3 l_gl (GL10.jstatic_GL_TEXTURE_2D) (GL10.jstatic_GL_TEXTURE_WRAP_T) (GL10.jstatic_GL_CLAMP_TO_EDGE))
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_drawRegion_9) (cl-defgeneric jm_drawRegion_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(cl-defmethod jm_drawRegion_9 ((this OpenGLESImage) l_gl l_viewHeight l_x_src l_y_src l_width l_height l_x l_y l_z)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_draw_4) (cl-defgeneric jm_draw_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_draw_4 ((this OpenGLESImage) l_gl l_x l_y l_z)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this OpenGLESImage))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLESImage.jstatic_TYPE)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this OpenGLESImage))
  (let (l_graphicsStrings)
    (cl-block jreturn
        (setf l_graphicsStrings (GraphicsStrings.jm_getInstance_0))
        (cl-return-from jreturn (jm_toString_0 (jm_appendfloat_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 this)) (JR.superCall (quote Image) (function jm_toString_0) this)) (slot-value l_graphicsStrings 'f_OPACITY)) (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_alphaf)))))))
(JR.inheritStatics "OpenGLESImage" "Image")
(JR.inheritStatics "OpenGLESImage" "OpenGLSurfaceChangedInterface")


(JR.classPackage "OpenGLESImage" "org.allbinary.image.opengles")

