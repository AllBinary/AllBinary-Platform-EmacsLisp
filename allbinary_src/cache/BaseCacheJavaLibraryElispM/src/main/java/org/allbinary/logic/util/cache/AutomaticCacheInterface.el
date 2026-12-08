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

(defclass AutomaticCacheInterface (JObject)
  ())

(JR.registerInterfaces (quote AutomaticCacheInterface) (quote (CacheInterface )))

(defun AutomaticCacheInterface.jnew_0 ()
  (let ((this (make-instance 'AutomaticCacheInterface)))
    (AutomaticCacheInterface.jinit_0 this)
    this))

(defun AutomaticCacheInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this AutomaticCacheInterface) l_key)
  (JR.throw (JR.newException "AbstractMethodError" "get")))
(JR.inheritStatics "AutomaticCacheInterface" "CacheInterface")


(JR.classPackage "AutomaticCacheInterface" "org.allbinary.logic.util.cache")

