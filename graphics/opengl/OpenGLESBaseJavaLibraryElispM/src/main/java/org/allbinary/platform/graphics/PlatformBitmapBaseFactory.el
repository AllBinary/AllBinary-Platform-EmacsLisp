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

(defclass PlatformBitmapBaseFactory (JObject)
  ())

(defvar PlatformBitmapBaseFactory.jcell_NULL_PLATFORM_BITMAP_BASE_FACTORY :jnone)
(defun PlatformBitmapBaseFactory.jstatic_NULL_PLATFORM_BITMAP_BASE_FACTORY ()
  (when (eq PlatformBitmapBaseFactory.jcell_NULL_PLATFORM_BITMAP_BASE_FACTORY :jnone) (setq PlatformBitmapBaseFactory.jcell_NULL_PLATFORM_BITMAP_BASE_FACTORY nil) (setq PlatformBitmapBaseFactory.jcell_NULL_PLATFORM_BITMAP_BASE_FACTORY (PlatformBitmapBaseFactory.jnew_0)))
  PlatformBitmapBaseFactory.jcell_NULL_PLATFORM_BITMAP_BASE_FACTORY)
(defun PlatformBitmapBaseFactory.jset_NULL_PLATFORM_BITMAP_BASE_FACTORY (value) (setq PlatformBitmapBaseFactory.jcell_NULL_PLATFORM_BITMAP_BASE_FACTORY value))
(gv-define-simple-setter PlatformBitmapBaseFactory.jstatic_NULL_PLATFORM_BITMAP_BASE_FACTORY PlatformBitmapBaseFactory.jset_NULL_PLATFORM_BITMAP_BASE_FACTORY)

(defun PlatformBitmapBaseFactory.jnew_0 ()
  (let ((this (make-instance 'PlatformBitmapBaseFactory)))
    (PlatformBitmapBaseFactory.jinit_0 this)
    this))

(defun PlatformBitmapBaseFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_createBitmap_1) (cl-defgeneric jm_createBitmap_1 (this p1)))
(cl-defmethod jm_createBitmap_1 ((this PlatformBitmapBaseFactory) l_image)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PlatformBitmapBase.jstatic_NULL_PLATFORM_BITMAP_BASE)))))


(JR.classPackage "PlatformBitmapBaseFactory" "org.allbinary.platform.graphics")

