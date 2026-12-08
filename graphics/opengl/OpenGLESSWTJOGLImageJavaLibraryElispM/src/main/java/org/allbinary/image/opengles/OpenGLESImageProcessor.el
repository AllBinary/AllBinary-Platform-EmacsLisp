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
;;;; package org.allbinary.image.opengles

(defclass OpenGLESImageProcessor (JObject)
  ())

(defvar OpenGLESImageProcessor.jcell_instance :jnone)
(defun OpenGLESImageProcessor.jstatic_instance ()
  (when (eq OpenGLESImageProcessor.jcell_instance :jnone) (setq OpenGLESImageProcessor.jcell_instance nil) (setq OpenGLESImageProcessor.jcell_instance (OpenGLESImageProcessor.jnew_0)))
  OpenGLESImageProcessor.jcell_instance)
(defun OpenGLESImageProcessor.jset_instance (value) (setq OpenGLESImageProcessor.jcell_instance value))
(gv-define-simple-setter OpenGLESImageProcessor.jstatic_instance OpenGLESImageProcessor.jset_instance)

(defun OpenGLESImageProcessor.jnew_0 ()
  (let ((this (make-instance 'OpenGLESImageProcessor)))
    (OpenGLESImageProcessor.jinit_0 this)
    this))

(defun OpenGLESImageProcessor.jinit_0 (this)
  this)

    
(defun OpenGLESImageProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLESImageProcessor.jstatic_instance)))))

    
(unless (fboundp 'jm_translate_3) (cl-defgeneric jm_translate_3 (this p1 p2 p3)))
(cl-defmethod jm_translate_3 ((this OpenGLESImageProcessor) l_gl l_translateX l_translateY)
  (let ()
    (cl-block jreturn
        (jm_glTranslatef_3 l_gl l_translateX l_translateY 0))))

    
(unless (fboundp 'jm_rotate_2) (cl-defgeneric jm_rotate_2 (this p1 p2)))
(cl-defmethod jm_rotate_2 ((this OpenGLESImageProcessor) l_gl l_angle)
  (let ()
    (cl-block jreturn
        (jm_glRotatef_4 l_gl (- l_angle) 0 0 1))))

    
(unless (fboundp 'jm_scale_3) (cl-defgeneric jm_scale_3 (this p1 p2 p3)))
(cl-defmethod jm_scale_3 ((this OpenGLESImageProcessor) l_gl l_scaleX l_scaleY)
  (let ()
    (cl-block jreturn
        (jm_glScalef_3 l_gl l_scaleX l_scaleY 1))))

    
(unless (fboundp 'jm_colorMask_5) (cl-defgeneric jm_colorMask_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_colorMask_5 ((this OpenGLESImageProcessor) l_gl l_red l_green l_blue l_alpha)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "OpenGLESImageProcessor" "org.allbinary.image.opengles")

