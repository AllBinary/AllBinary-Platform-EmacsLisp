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
;;;; package org.allbinary.logic.system

(defclass PlatformAssetManager (JObject)
  ())

(defvar PlatformAssetManager.jcell_instance :jnone)
(defun PlatformAssetManager.jstatic_instance ()
  (when (eq PlatformAssetManager.jcell_instance :jnone) (setq PlatformAssetManager.jcell_instance nil) (setq PlatformAssetManager.jcell_instance (PlatformAssetManager.jnew_0)))
  PlatformAssetManager.jcell_instance)
(defun PlatformAssetManager.jset_instance (value) (setq PlatformAssetManager.jcell_instance value))
(gv-define-simple-setter PlatformAssetManager.jstatic_instance PlatformAssetManager.jset_instance)

(defun PlatformAssetManager.jnew_0 ()
  (let ((this (make-instance 'PlatformAssetManager)))
    (PlatformAssetManager.jinit_0 this)
    this))

(defun PlatformAssetManager.jinit_0 (this)
  this)

    
(defun PlatformAssetManager.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PlatformAssetManager.jstatic_instance)))))

    
(unless (fboundp 'jm_getResourceAsStream_1) (cl-defgeneric jm_getResourceAsStream_1 (this p1)))
(cl-defmethod jm_getResourceAsStream_1 ((this PlatformAssetManager) l_resource)
  (let (l_resourceUtil l_inputStream)
    (cl-block jreturn
        (setf l_resourceUtil (ResourceUtil.jm_getInstance_0))
        (setf l_inputStream (jm_getResourceAsStream_1 l_resourceUtil l_resource))
        (cl-return-from jreturn l_inputStream))))


(JR.classPackage "PlatformAssetManager" "org.allbinary.logic.system")

