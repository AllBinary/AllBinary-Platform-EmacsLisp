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

(defclass OpenGLESImageExclusionUtil (JObject)
  ((f_list :initform nil)))

(defvar OpenGLESImageExclusionUtil.jcell_instance :jnone)
(defun OpenGLESImageExclusionUtil.jstatic_instance ()
  (when (eq OpenGLESImageExclusionUtil.jcell_instance :jnone) (setq OpenGLESImageExclusionUtil.jcell_instance nil) (setq OpenGLESImageExclusionUtil.jcell_instance (OpenGLESImageExclusionUtil.jnew_0)))
  OpenGLESImageExclusionUtil.jcell_instance)
(defun OpenGLESImageExclusionUtil.jset_instance (value) (setq OpenGLESImageExclusionUtil.jcell_instance value))
(gv-define-simple-setter OpenGLESImageExclusionUtil.jstatic_instance OpenGLESImageExclusionUtil.jset_instance)

(defun OpenGLESImageExclusionUtil.jnew_0 ()
  (let ((this (make-instance 'OpenGLESImageExclusionUtil)))
    (OpenGLESImageExclusionUtil.jinit_0 this)
    this))

(defun OpenGLESImageExclusionUtil.jinit_0 (this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  this)

    
(defun OpenGLESImageExclusionUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLESImageExclusionUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_isCustomScaling_1) (cl-defgeneric jm_isCustomScaling_1 (this p1)))
(cl-defmethod jm_isCustomScaling_1 ((this OpenGLESImageExclusionUtil) l_image)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))


(JR.classPackage "OpenGLESImageExclusionUtil" "org.allbinary.image.opengles")

