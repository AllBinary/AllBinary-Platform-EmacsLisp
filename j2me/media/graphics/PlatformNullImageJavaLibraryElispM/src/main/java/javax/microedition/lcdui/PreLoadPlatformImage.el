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
(defclass PreLoadPlatformImage (PlatformImage)
  ())

(defvar PreLoadPlatformImage.jcell_instance :jnone)
(defun PreLoadPlatformImage.jstatic_instance ()
  (when (eq PreLoadPlatformImage.jcell_instance :jnone) (setq PreLoadPlatformImage.jcell_instance nil) (setq PreLoadPlatformImage.jcell_instance (PreLoadPlatformImage.jnew_0)))
  PreLoadPlatformImage.jcell_instance)
(defun PreLoadPlatformImage.jset_instance (value) (setq PreLoadPlatformImage.jcell_instance value))
(gv-define-simple-setter PreLoadPlatformImage.jstatic_instance PreLoadPlatformImage.jset_instance)

(defun PreLoadPlatformImage.jnew_0 ()
  (let ((this (make-instance 'PreLoadPlatformImage)))
    (PreLoadPlatformImage.jinit_0 this)
    this))

(defun PreLoadPlatformImage.jinit_0 (this)
  (JR.superInit "PlatformImage" 0 this)
  this)

    
(defun PreLoadPlatformImage.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PreLoadPlatformImage.jstatic_instance)))))
(JR.inheritStatics "PreLoadPlatformImage" "PlatformImage")


(JR.classPackage "PreLoadPlatformImage" "javax.microedition.lcdui")

