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

(defclass OpenGLVUtilBase (JObject)
  ())

(defun OpenGLVUtilBase.jnew_0 ()
  (let ((this (make-instance 'OpenGLVUtilBase)))
    (OpenGLVUtilBase.jinit_0 this)
    this))

(defun OpenGLVUtilBase.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_glTexEnvix_4) (cl-defgeneric jm_glTexEnvix_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glTexEnvix_4 ((this OpenGLVUtilBase) l_gl l_target l_pname l_param)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glTexParameterix_4) (cl-defgeneric jm_glTexParameterix_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glTexParameterix_4 ((this OpenGLVUtilBase) l_gl l_target l_pname l_param)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_glGenerateMipmap_4) (cl-defgeneric jm_glGenerateMipmap_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_glGenerateMipmap_4 ((this OpenGLVUtilBase) l_gl l_textureId l_target l_generateMipMap)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "OpenGLVUtilBase" "org.allbinary.graphics.opengles")

