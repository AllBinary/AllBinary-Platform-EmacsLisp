;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.graphics.opengles

(defclass OpenGLVUtil (OpenGLVUtilBase)
  ())

(defvar OpenGLVUtil.jcell_instance :jnone)
(defun OpenGLVUtil.jstatic_instance ()
  (when (eq OpenGLVUtil.jcell_instance :jnone) (setq OpenGLVUtil.jcell_instance nil) (setq OpenGLVUtil.jcell_instance (OpenGLVUtil.jnew_0)))
  OpenGLVUtil.jcell_instance)
(defun OpenGLVUtil.jset_instance (value) (setq OpenGLVUtil.jcell_instance value))
(gv-define-simple-setter OpenGLVUtil.jstatic_instance OpenGLVUtil.jset_instance)

(defun OpenGLVUtil.jnew_0 ()
  (let ((this (make-instance 'OpenGLVUtil)))
    (OpenGLVUtil.jinit_0 this)
    this))

(defun OpenGLVUtil.jinit_0 (this)
  (JR.superInit "OpenGLVUtilBase" 0 this)
  this)

    
(defun OpenGLVUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLVUtil.jstatic_instance)))))
(JR.inheritStatics "OpenGLVUtil" "OpenGLVUtilBase")


(JR.classPackage "OpenGLVUtil" "org.allbinary.graphics.opengles")

