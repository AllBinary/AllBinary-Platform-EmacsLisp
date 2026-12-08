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

(defclass ColorAttributePointerOpenGLProcessor (ObjectThreedOpenGLProcessor)
  ())

(defvar ColorAttributePointerOpenGLProcessor.jcell_instance :jnone)
(defun ColorAttributePointerOpenGLProcessor.jstatic_instance ()
  (when (eq ColorAttributePointerOpenGLProcessor.jcell_instance :jnone) (setq ColorAttributePointerOpenGLProcessor.jcell_instance nil) (setq ColorAttributePointerOpenGLProcessor.jcell_instance (ColorAttributePointerOpenGLProcessor.jnew_0)))
  ColorAttributePointerOpenGLProcessor.jcell_instance)
(defun ColorAttributePointerOpenGLProcessor.jset_instance (value) (setq ColorAttributePointerOpenGLProcessor.jcell_instance value))
(gv-define-simple-setter ColorAttributePointerOpenGLProcessor.jstatic_instance ColorAttributePointerOpenGLProcessor.jset_instance)

    
(defun ColorAttributePointerOpenGLProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ColorAttributePointerOpenGLProcessor.jstatic_instance)))))

    
(defun ColorAttributePointerOpenGLProcessor.jnew_0 ()
  (let ((this (make-instance 'ColorAttributePointerOpenGLProcessor)))
    (ColorAttributePointerOpenGLProcessor.jinit_0 this)
    this))

(defun ColorAttributePointerOpenGLProcessor.jinit_0 (this)
  (JR.superInit "ObjectThreedOpenGLProcessor" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this ColorAttributePointerOpenGLProcessor) l_gl l_anyType)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "ColorAttributePointerOpenGLProcessor" "ObjectThreedOpenGLProcessor")


(JR.classPackage "ColorAttributePointerOpenGLProcessor" "org.allbinary.graphics.opengles")

