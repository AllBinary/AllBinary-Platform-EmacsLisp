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
;;;; package org.allbinary.image.opengles

(defclass OpenGLESImageTranslate (JObject)
  ())

(defvar OpenGLESImageTranslate.jcell_instance :jnone)
(defun OpenGLESImageTranslate.jstatic_instance ()
  (when (eq OpenGLESImageTranslate.jcell_instance :jnone) (setq OpenGLESImageTranslate.jcell_instance nil) (setq OpenGLESImageTranslate.jcell_instance (OpenGLESImageTranslate.jnew_0)))
  OpenGLESImageTranslate.jcell_instance)
(defun OpenGLESImageTranslate.jset_instance (value) (setq OpenGLESImageTranslate.jcell_instance value))
(gv-define-simple-setter OpenGLESImageTranslate.jstatic_instance OpenGLESImageTranslate.jset_instance)

(defun OpenGLESImageTranslate.jnew_0 ()
  (let ((this (make-instance 'OpenGLESImageTranslate)))
    (OpenGLESImageTranslate.jinit_0 this)
    this))

(defun OpenGLESImageTranslate.jinit_0 (this)
  this)

    
(defun OpenGLESImageTranslate.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLESImageTranslate.jstatic_instance)))))

    
(unless (fboundp 'jm_translate_4) (cl-defgeneric jm_translate_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_translate_4 ((this OpenGLESImageTranslate) l_gl l_openGLESImage l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_translate_3 (slot-value l_openGLESImage 'f_imageProcessor) l_gl l_x l_y))))

    
(unless (fboundp 'jm_translate2_2) (cl-defgeneric jm_translate2_2 (this p1 p2)))
(cl-defmethod jm_translate2_2 ((this OpenGLESImageTranslate) l_gl l_openGLESImage)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "OpenGLESImageTranslate" "org.allbinary.image.opengles")

