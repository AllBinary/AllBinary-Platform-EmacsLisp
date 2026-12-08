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

(defclass CacheableInterface (JObject)
  ())

(defun CacheableInterface.jnew_0 ()
  (let ((this (make-instance 'CacheableInterface)))
    (CacheableInterface.jinit_0 this)
    this))

(defun CacheableInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this CacheableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getKey")))


(JR.classPackage "CacheableInterface" "org.allbinary.logic.util.cache")

