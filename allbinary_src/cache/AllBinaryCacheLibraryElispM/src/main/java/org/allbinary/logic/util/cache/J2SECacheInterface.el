;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass J2SECacheInterface (JObject)
  ())

(JR.registerInterfaces (quote J2SECacheInterface) (quote (AutomaticCacheInterface )))

(defun J2SECacheInterface.jnew_0 ()
  (let ((this (make-instance 'J2SECacheInterface)))
    (J2SECacheInterface.jinit_0 this)
    this))

(defun J2SECacheInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_keySet_0) (cl-defgeneric jm_keySet_0 (this)))
(cl-defmethod jm_keySet_0 ((this J2SECacheInterface))
  (JR.throw (JR.newException "AbstractMethodError" "keySet")))
(JR.inheritStatics "J2SECacheInterface" "AutomaticCacheInterface")


(JR.classPackage "J2SECacheInterface" "org.allbinary.logic.util.cache")

