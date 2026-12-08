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
;;;; package org.allbinary.logic.java.anyType.clazz.loader

(defclass ClassLoaderUtil (JObject)
  ())

    
(defun ClassLoaderUtil.jnew_0 ()
  (let ((this (make-instance 'ClassLoaderUtil)))
    (ClassLoaderUtil.jinit_0 this)
    this))

(defun ClassLoaderUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ClassLoaderUtil.jm_getName_1 (l_anyType)
  (let (l_classLoader)
    (cl-block jreturn
        (setf l_classLoader (jm_getClassLoader_0 (JR.className l_anyType)))
        (if (not (null l_classLoader))
            (progn
            (cl-return-from jreturn (JR.concat "ClassLoader: " (JR.className l_classLoader)))))
        (JR.throw (JR.newException "Exception" "Unable to get ClassLoader")))))


(JR.classPackage "ClassLoaderUtil" "org.allbinary.logic.java.anyType.clazz.loader")

