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
;;;; package org.allbinary.animation.image

(defclass ImageArrayRotationAnimationCacheableInterfaceFactory (JObject)
  ())

(JR.registerInterfaces (quote ImageArrayRotationAnimationCacheableInterfaceFactory) (quote (CacheableInterfaceFactoryInterface )))

(defun ImageArrayRotationAnimationCacheableInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'ImageArrayRotationAnimationCacheableInterfaceFactory)))
    (ImageArrayRotationAnimationCacheableInterfaceFactory.jinit_0 this)
    this))

(defun ImageArrayRotationAnimationCacheableInterfaceFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this ImageArrayRotationAnimationCacheableInterfaceFactory) l_key)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageArrayRotationAnimationCacheable.jnew_2 l_key (AnimationBehavior.jm_getInstance_0))))))
(JR.inheritStatics "ImageArrayRotationAnimationCacheableInterfaceFactory" "CacheableInterfaceFactoryInterface")


(JR.classPackage "ImageArrayRotationAnimationCacheableInterfaceFactory" "org.allbinary.animation.image")

