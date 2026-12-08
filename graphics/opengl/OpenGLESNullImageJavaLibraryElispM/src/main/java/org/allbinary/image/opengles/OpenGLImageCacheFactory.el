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
(defclass OpenGLImageCacheFactory (JObject)
  ())

(defvar OpenGLImageCacheFactory.jcell_IMAGE_CACHE :jnone)
(defun OpenGLImageCacheFactory.jstatic_IMAGE_CACHE ()
  (when (eq OpenGLImageCacheFactory.jcell_IMAGE_CACHE :jnone) (setq OpenGLImageCacheFactory.jcell_IMAGE_CACHE nil) (setq OpenGLImageCacheFactory.jcell_IMAGE_CACHE (ImageCache.jstatic_NULL_IMAGE_CACHE)))
  OpenGLImageCacheFactory.jcell_IMAGE_CACHE)
(defun OpenGLImageCacheFactory.jset_IMAGE_CACHE (value) (setq OpenGLImageCacheFactory.jcell_IMAGE_CACHE value))
(gv-define-simple-setter OpenGLImageCacheFactory.jstatic_IMAGE_CACHE OpenGLImageCacheFactory.jset_IMAGE_CACHE)

(defun OpenGLImageCacheFactory.jnew_0 ()
  (let ((this (make-instance 'OpenGLImageCacheFactory)))
    (OpenGLImageCacheFactory.jinit_0 this)
    this))

(defun OpenGLImageCacheFactory.jinit_0 (this)
  this)

    
(defun OpenGLImageCacheFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLImageCacheFactory.jstatic_IMAGE_CACHE)))))

    
(defun OpenGLImageCacheFactory.jm_init_0 ()
  (let ()
    (cl-block jreturn
        (if (null (OpenGLImageCacheFactory.jstatic_IMAGE_CACHE))
            (progn
            nil)))))


(JR.classPackage "OpenGLImageCacheFactory" "org.allbinary.image.opengles")

