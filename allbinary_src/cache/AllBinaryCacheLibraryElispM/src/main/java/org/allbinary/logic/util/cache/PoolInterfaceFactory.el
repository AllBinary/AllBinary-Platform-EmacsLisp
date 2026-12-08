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

(defclass PoolInterfaceFactory (JObject)
  ())

    
(defun PoolInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'PoolInterfaceFactory)))
    (PoolInterfaceFactory.jinit_0 this)
    this))

(defun PoolInterfaceFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun PoolInterfaceFactory.jm_getInstance_3 (l_cacheableInterfaceFactoryInterface l_poolType l_cachePolicy)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (JR.concat "No Such PoolType: " (jm_toString_0 l_poolType)))))))


(JR.classPackage "PoolInterfaceFactory" "org.allbinary.logic.util.cache")

