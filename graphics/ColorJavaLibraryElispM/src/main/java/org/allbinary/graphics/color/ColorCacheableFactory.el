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
;;;; package org.allbinary.graphics.color

(defclass ColorCacheableFactory (JObject)
  ())

(JR.registerInterfaces (quote ColorCacheableFactory) (quote (CacheableInterfaceFactoryInterface )))

    
(defun ColorCacheableFactory.jnew_0 ()
  (let ((this (make-instance 'ColorCacheableFactory)))
    (ColorCacheableFactory.jinit_0 this)
    this))

(defun ColorCacheableFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this ColorCacheableFactory) l_key)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ColorCacheable.jnew_1 l_key)))))
(JR.inheritStatics "ColorCacheableFactory" "CacheableInterfaceFactoryInterface")


(JR.classPackage "ColorCacheableFactory" "org.allbinary.graphics.color")

