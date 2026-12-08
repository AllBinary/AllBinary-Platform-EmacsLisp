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
;;;; package org.allbinary.media.image.io

(defclass IIOImageCacheableFactory (JObject)
  ())

(JR.registerInterfaces (quote IIOImageCacheableFactory) (quote (CacheableInterfaceFactoryInterface )))

    
(defun IIOImageCacheableFactory.jnew_0 ()
  (let ((this (make-instance 'IIOImageCacheableFactory)))
    (IIOImageCacheableFactory.jinit_0 this)
    this))

(defun IIOImageCacheableFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this IIOImageCacheableFactory) l_key)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (IIOImageCacheable.jnew_1 l_key)))))
(JR.inheritStatics "IIOImageCacheableFactory" "CacheableInterfaceFactoryInterface")


(JR.classPackage "IIOImageCacheableFactory" "org.allbinary.media.image.io")

