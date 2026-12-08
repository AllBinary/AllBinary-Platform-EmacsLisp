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
;;;; package org.allbinary.media.image.cache

(defclass BufferedImageCacheableFactory (JObject)
  ())

(JR.registerInterfaces (quote BufferedImageCacheableFactory) (quote (CacheableInterfaceFactoryInterface )))

    
(defun BufferedImageCacheableFactory.jnew_0 ()
  (let ((this (make-instance 'BufferedImageCacheableFactory)))
    (BufferedImageCacheableFactory.jinit_0 this)
    this))

(defun BufferedImageCacheableFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this BufferedImageCacheableFactory) l_key)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BufferedImageCacheable.jnew_1 l_key)))))
(JR.inheritStatics "BufferedImageCacheableFactory" "CacheableInterfaceFactoryInterface")


(JR.classPackage "BufferedImageCacheableFactory" "org.allbinary.media.image.cache")

