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
;;;; package javax.microedition.lcdui

;PlatformNullImageJavaLibrary
(defclass PostLoadPlatformImage (PlatformImage)
  ())

(defvar PostLoadPlatformImage.jcell_instance :jnone)
(defun PostLoadPlatformImage.jstatic_instance ()
  (when (eq PostLoadPlatformImage.jcell_instance :jnone) (setq PostLoadPlatformImage.jcell_instance nil) (setq PostLoadPlatformImage.jcell_instance (PostLoadPlatformImage.jnew_0)))
  PostLoadPlatformImage.jcell_instance)
(defun PostLoadPlatformImage.jset_instance (value) (setq PostLoadPlatformImage.jcell_instance value))
(gv-define-simple-setter PostLoadPlatformImage.jstatic_instance PostLoadPlatformImage.jset_instance)

(defun PostLoadPlatformImage.jnew_0 ()
  (let ((this (make-instance 'PostLoadPlatformImage)))
    (PostLoadPlatformImage.jinit_0 this)
    this))

(defun PostLoadPlatformImage.jinit_0 (this)
  (JR.superInit "PlatformImage" 0 this)
  this)

    
(defun PostLoadPlatformImage.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PostLoadPlatformImage.jstatic_instance)))))
(JR.inheritStatics "PostLoadPlatformImage" "PlatformImage")


(JR.classPackage "PostLoadPlatformImage" "javax.microedition.lcdui")

