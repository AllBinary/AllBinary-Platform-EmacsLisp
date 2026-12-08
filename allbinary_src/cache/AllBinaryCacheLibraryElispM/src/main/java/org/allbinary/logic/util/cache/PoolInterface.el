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

(defclass PoolInterface (JObject)
  ())

(JR.registerInterfaces (quote PoolInterface) (quote (CacheInterface )))

(defun PoolInterface.jnew_0 ()
  (let ((this (make-instance 'PoolInterface)))
    (PoolInterface.jinit_0 this)
    this))

(defun PoolInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this PoolInterface) l_key)
  (JR.throw (JR.newException "AbstractMethodError" "remove")))
(JR.inheritStatics "PoolInterface" "CacheInterface")


(JR.classPackage "PoolInterface" "org.allbinary.logic.util.cache")

