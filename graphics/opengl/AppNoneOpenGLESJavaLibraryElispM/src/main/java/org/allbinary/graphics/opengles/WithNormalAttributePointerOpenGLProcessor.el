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

(defclass WithNormalAttributePointerOpenGLProcessor (ObjectThreedOpenGLProcessor)
  ())

(defvar WithNormalAttributePointerOpenGLProcessor.jcell_instance :jnone)
(defun WithNormalAttributePointerOpenGLProcessor.jstatic_instance ()
  (when (eq WithNormalAttributePointerOpenGLProcessor.jcell_instance :jnone) (setq WithNormalAttributePointerOpenGLProcessor.jcell_instance nil) (setq WithNormalAttributePointerOpenGLProcessor.jcell_instance (WithNormalAttributePointerOpenGLProcessor.jnew_0)))
  WithNormalAttributePointerOpenGLProcessor.jcell_instance)
(defun WithNormalAttributePointerOpenGLProcessor.jset_instance (value) (setq WithNormalAttributePointerOpenGLProcessor.jcell_instance value))
(gv-define-simple-setter WithNormalAttributePointerOpenGLProcessor.jstatic_instance WithNormalAttributePointerOpenGLProcessor.jset_instance)

    
(defun WithNormalAttributePointerOpenGLProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WithNormalAttributePointerOpenGLProcessor.jstatic_instance)))))

    
(defun WithNormalAttributePointerOpenGLProcessor.jnew_0 ()
  (let ((this (make-instance 'WithNormalAttributePointerOpenGLProcessor)))
    (WithNormalAttributePointerOpenGLProcessor.jinit_0 this)
    this))

(defun WithNormalAttributePointerOpenGLProcessor.jinit_0 (this)
  (JR.superInit "ObjectThreedOpenGLProcessor" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this WithNormalAttributePointerOpenGLProcessor) l_gl l_aObject3d)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "WithNormalAttributePointerOpenGLProcessor" "ObjectThreedOpenGLProcessor")


(JR.classPackage "WithNormalAttributePointerOpenGLProcessor" "org.allbinary.graphics.opengles")

