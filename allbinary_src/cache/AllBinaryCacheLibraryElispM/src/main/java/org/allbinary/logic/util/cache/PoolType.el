;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2007 AllBinary 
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

(defclass PoolType (JObject)
  ((f_cacheType :initform nil)))

    
(defun PoolType.jnew_1 (l_cacheType)
  (let ((this (make-instance 'PoolType)))
    (PoolType.jinit_1 this l_cacheType)
    this))

(defun PoolType.jinit_1 (this l_cacheType)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_cacheType) l_cacheType)))
  this)

    
(unless (fboundp 'jm_getCacheType_0) (cl-defgeneric jm_getCacheType_0 (this)))
(cl-defmethod jm_getCacheType_0 ((this PoolType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_cacheType)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this PoolType))
  (let (l_POOL_TYPE)
    (cl-block jreturn
        (setf l_POOL_TYPE "PoolType: ")
        (cl-return-from jreturn (JR.concat l_POOL_TYPE (jm_toString_0 (jm_getCacheType_0 this)))))))


(JR.classPackage "PoolType" "org.allbinary.logic.util.cache")

