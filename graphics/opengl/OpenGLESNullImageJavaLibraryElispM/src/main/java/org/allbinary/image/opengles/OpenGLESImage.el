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

;OpenGLESNullImageJavaLibrary
(defclass OpenGLESImage (Image)
  ((f_commonStrings :initform nil)
   (f_textureFactory :initform nil)
   (f_openGLBitmap :initform nil)
   (f_openGLESImageProperties :initform nil)
   (f_imageProcessor :initform nil)
   (f_openGLESImageTranslate :initform nil)))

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
  (JR.superInit "Image" 0 this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_openGLESImageProperties) (OpenGLESImageProperties.jnew_0))
    (setf (slot-value this 'f_imageProcessor) (OpenGLESImageProcessor.jm_getInstance_0))
    (setf (slot-value this 'f_openGLESImageTranslate) (OpenGLESImageTranslate.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_openGLBitmap) (jm_createBitmap_1 l_bitmapFactory l_image))
        (setf (JR.lexicalField this 'f_textureFactory) l_textureFactory)))
  this)

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this OpenGLESImage) l_gl)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_initTexture_1) (cl-defgeneric jm_initTexture_1 (this p1)))
(cl-defmethod jm_initTexture_1 ((this OpenGLESImage) l_gl)
  (let ()
    (cl-block jreturn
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
(JR.inheritStatics "OpenGLESImage" "Image")
(JR.inheritStatics "OpenGLESImage" "OpenGLSurfaceChangedInterface")


(JR.classPackage "OpenGLESImage" "org.allbinary.image.opengles")

