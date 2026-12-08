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
;;;; package org.allbinary.platform.graphics

(defclass PlatformBitmapBase (JObject)
  ())

(defun PlatformBitmapBase.jnew_0 ()
  (let ((this (make-instance 'PlatformBitmapBase)))
    (PlatformBitmapBase.jinit_0 this)
    this))

(defun PlatformBitmapBase.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getImage_0) (cl-defgeneric jm_getImage_0 (this)))
(cl-defmethod jm_getImage_0 ((this PlatformBitmapBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullImage.jstatic_NULL_IMAGE)))))


(JR.classPackage "PlatformBitmapBase" "org.allbinary.platform.graphics")

