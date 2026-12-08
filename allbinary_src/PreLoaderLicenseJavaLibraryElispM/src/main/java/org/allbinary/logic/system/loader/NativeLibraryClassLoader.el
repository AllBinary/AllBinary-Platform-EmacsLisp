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
;;;; package org.allbinary.logic.system.loader

(defclass NativeLibraryClassLoader (ClassLoader)
  ((f_message :initform nil)))

    
(defun NativeLibraryClassLoader.jnew_1 (l_parent)
  (let ((this (make-instance 'NativeLibraryClassLoader)))
    (NativeLibraryClassLoader.jinit_1 this l_parent)
    this))

(defun NativeLibraryClassLoader.jinit_1 (this l_parent)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ClassLoader" 1 this l_parent)
    (setf (slot-value this 'f_message) "This Class Loader Does Not Load Classes - Only For Loading and Unloading of Native Libraries") nil)))
  this)
(JR.inheritStatics "NativeLibraryClassLoader" "ClassLoader")


(JR.classPackage "NativeLibraryClassLoader" "org.allbinary.logic.system.loader")

