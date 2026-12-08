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
;;;; package org.allbinary.logic.util.cache

(defclass BasicArrayListCacheableInterfaceFactory (JObject)
  ())

(JR.registerInterfaces (quote BasicArrayListCacheableInterfaceFactory) (quote (CacheableInterfaceFactoryInterface )))

(defun BasicArrayListCacheableInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'BasicArrayListCacheableInterfaceFactory)))
    (BasicArrayListCacheableInterfaceFactory.jinit_0 this)
    this))

(defun BasicArrayListCacheableInterfaceFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this BasicArrayListCacheableInterfaceFactory) l_key)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicArrayListCacheable.jnew_0)))))
(JR.inheritStatics "BasicArrayListCacheableInterfaceFactory" "CacheableInterfaceFactoryInterface")


(JR.classPackage "BasicArrayListCacheableInterfaceFactory" "org.allbinary.logic.util.cache")

