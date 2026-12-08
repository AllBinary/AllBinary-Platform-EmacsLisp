;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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

(defclass OpenGLFeatureUtil (JObject)
  ())

(defvar OpenGLFeatureUtil.jcell_instance :jnone)
(defun OpenGLFeatureUtil.jstatic_instance ()
  (when (eq OpenGLFeatureUtil.jcell_instance :jnone) (setq OpenGLFeatureUtil.jcell_instance nil) (setq OpenGLFeatureUtil.jcell_instance (OpenGLFeatureUtil.jnew_0)))
  OpenGLFeatureUtil.jcell_instance)
(defun OpenGLFeatureUtil.jset_instance (value) (setq OpenGLFeatureUtil.jcell_instance value))
(gv-define-simple-setter OpenGLFeatureUtil.jstatic_instance OpenGLFeatureUtil.jset_instance)

    
(defun OpenGLFeatureUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLFeatureUtil.jstatic_instance)))))

    
(defun OpenGLFeatureUtil.jnew_0 ()
  (let ((this (make-instance 'OpenGLFeatureUtil)))
    (OpenGLFeatureUtil.jinit_0 this)
    this))

(defun OpenGLFeatureUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_isAnyThreed_0) (cl-defgeneric jm_isAnyThreed_0 (this)))
(cl-defmethod jm_isAnyThreed_0 ((this OpenGLFeatureUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))


(JR.classPackage "OpenGLFeatureUtil" "org.allbinary.graphics.opengles")

