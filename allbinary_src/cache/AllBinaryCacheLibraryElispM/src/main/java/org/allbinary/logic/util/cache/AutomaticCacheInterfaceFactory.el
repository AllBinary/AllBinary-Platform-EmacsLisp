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

(defclass AutomaticCacheInterfaceFactory (JObject)
  ())

    
(defun AutomaticCacheInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'AutomaticCacheInterfaceFactory)))
    (AutomaticCacheInterfaceFactory.jinit_0 this)
    this))

(defun AutomaticCacheInterfaceFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun AutomaticCacheInterfaceFactory.jm_getInstance_3 (l_cacheableInterfaceFactoryInterface l_cacheType l_cachePolicy)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (JR.concat "No such " (jm_toString_0 l_cacheType)))))))


(JR.classPackage "AutomaticCacheInterfaceFactory" "org.allbinary.logic.util.cache")

