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
;;;; package org.allbinary.image

(defclass ImageCacheFactory (JObject)
  ())

(defvar ImageCacheFactory.jcell_IMAGE_CACHE :jnone)
(defun ImageCacheFactory.jstatic_IMAGE_CACHE ()
  (when (eq ImageCacheFactory.jcell_IMAGE_CACHE :jnone) (setq ImageCacheFactory.jcell_IMAGE_CACHE nil) (setq ImageCacheFactory.jcell_IMAGE_CACHE (ImageCache.jnew_0)))
  ImageCacheFactory.jcell_IMAGE_CACHE)
(defun ImageCacheFactory.jset_IMAGE_CACHE (value) (setq ImageCacheFactory.jcell_IMAGE_CACHE value))
(gv-define-simple-setter ImageCacheFactory.jstatic_IMAGE_CACHE ImageCacheFactory.jset_IMAGE_CACHE)

(defun ImageCacheFactory.jnew_0 ()
  (let ((this (make-instance 'ImageCacheFactory)))
    (ImageCacheFactory.jinit_0 this)
    this))

(defun ImageCacheFactory.jinit_0 (this)
  this)

    
(defun ImageCacheFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageCacheFactory.jstatic_IMAGE_CACHE)))))

    
(defun ImageCacheFactory.jm_init_0 ()
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "ImageCacheFactory" "org.allbinary.image")

