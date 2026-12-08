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
;;;; package org.allbinary.platform.opengles

(defclass PlatformTextureBaseFactory (JObject)
  ((f_commonStrings :initform nil)))

(defvar PlatformTextureBaseFactory.jcell_NULL_PLATFORM_TEXTURE_BASE_FACTORY :jnone)
(defun PlatformTextureBaseFactory.jstatic_NULL_PLATFORM_TEXTURE_BASE_FACTORY ()
  (when (eq PlatformTextureBaseFactory.jcell_NULL_PLATFORM_TEXTURE_BASE_FACTORY :jnone) (setq PlatformTextureBaseFactory.jcell_NULL_PLATFORM_TEXTURE_BASE_FACTORY nil) (setq PlatformTextureBaseFactory.jcell_NULL_PLATFORM_TEXTURE_BASE_FACTORY (PlatformTextureBaseFactory.jnew_0)))
  PlatformTextureBaseFactory.jcell_NULL_PLATFORM_TEXTURE_BASE_FACTORY)
(defun PlatformTextureBaseFactory.jset_NULL_PLATFORM_TEXTURE_BASE_FACTORY (value) (setq PlatformTextureBaseFactory.jcell_NULL_PLATFORM_TEXTURE_BASE_FACTORY value))
(gv-define-simple-setter PlatformTextureBaseFactory.jstatic_NULL_PLATFORM_TEXTURE_BASE_FACTORY PlatformTextureBaseFactory.jset_NULL_PLATFORM_TEXTURE_BASE_FACTORY)

(defun PlatformTextureBaseFactory.jnew_0 ()
  (let ((this (make-instance 'PlatformTextureBaseFactory)))
    (PlatformTextureBaseFactory.jinit_0 this)
    this))

(defun PlatformTextureBaseFactory.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_load_6) (cl-defgeneric jm_load_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_load_6 ((this PlatformTextureBaseFactory) l_gl l_target l_level l_image l_border l_flip)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "PlatformTextureBaseFactory" "org.allbinary.platform.opengles")

