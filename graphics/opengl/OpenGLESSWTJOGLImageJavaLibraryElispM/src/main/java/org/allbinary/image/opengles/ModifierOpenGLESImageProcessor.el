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

(defclass ModifierOpenGLESImageProcessor (OpenGLESImageProcessor)
  ())

(defvar ModifierOpenGLESImageProcessor.jcell_instanceC :jnone)
(defun ModifierOpenGLESImageProcessor.jstatic_instanceC ()
  (when (eq ModifierOpenGLESImageProcessor.jcell_instanceC :jnone) (setq ModifierOpenGLESImageProcessor.jcell_instanceC nil) (setq ModifierOpenGLESImageProcessor.jcell_instanceC (ModifierOpenGLESImageProcessor.jnew_0)))
  ModifierOpenGLESImageProcessor.jcell_instanceC)
(defun ModifierOpenGLESImageProcessor.jset_instanceC (value) (setq ModifierOpenGLESImageProcessor.jcell_instanceC value))
(gv-define-simple-setter ModifierOpenGLESImageProcessor.jstatic_instanceC ModifierOpenGLESImageProcessor.jset_instanceC)

(defun ModifierOpenGLESImageProcessor.jnew_0 ()
  (let ((this (make-instance 'ModifierOpenGLESImageProcessor)))
    (ModifierOpenGLESImageProcessor.jinit_0 this)
    this))

(defun ModifierOpenGLESImageProcessor.jinit_0 (this)
  (JR.superInit "OpenGLESImageProcessor" 0 this)
  this)

    
(defun ModifierOpenGLESImageProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ModifierOpenGLESImageProcessor.jstatic_instanceC)))))

    
(unless (fboundp 'jm_colorMask_5) (cl-defgeneric jm_colorMask_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_colorMask_5 ((this ModifierOpenGLESImageProcessor) l_gl l_red l_green l_blue l_alpha)
  (let ()
    (cl-block jreturn
        (jm_glColor4f_4 l_gl l_red l_green l_blue l_alpha))))
(JR.inheritStatics "ModifierOpenGLESImageProcessor" "OpenGLESImageProcessor")


(JR.classPackage "ModifierOpenGLESImageProcessor" "org.allbinary.image.opengles")

