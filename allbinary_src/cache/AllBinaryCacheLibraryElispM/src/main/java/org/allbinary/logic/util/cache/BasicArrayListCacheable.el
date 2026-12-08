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

(defclass BasicArrayListCacheable (BasicArrayListD)
  ())

(JR.registerInterfaces (quote BasicArrayListCacheable) (quote (CacheableInterface )))

(defun BasicArrayListCacheable.jnew_0 ()
  (let ((this (make-instance 'BasicArrayListCacheable)))
    (BasicArrayListCacheable.jinit_0 this)
    this))

(defun BasicArrayListCacheable.jinit_0 (this)
  (JR.superInit "BasicArrayListD" 0 this)
  this)

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this BasicArrayListCacheable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))
(JR.inheritStatics "BasicArrayListCacheable" "BasicArrayListD")
(JR.inheritStatics "BasicArrayListCacheable" "CacheableInterface")


(JR.classPackage "BasicArrayListCacheable" "org.allbinary.logic.util.cache")

