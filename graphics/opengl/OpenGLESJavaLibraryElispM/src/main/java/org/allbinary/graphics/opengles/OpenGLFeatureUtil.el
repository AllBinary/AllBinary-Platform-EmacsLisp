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
  ((f_anyThreed :initform nil)))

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
    
  (let (l_openGLConfiguration l_features l_openGLFeatureFactory)
    (cl-block jreturn
        (setf l_openGLConfiguration (OpenGLConfiguration.jm_getInstance_0))
        (setf l_features (Features.jm_getInstance_0))
        (setf l_openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_anyThreed) (and (jm_isOpenGL_0 l_openGLConfiguration) (or (jm_isFeature_1 l_features (slot-value l_openGLFeatureFactory 'f_OPENGL_2D_AND_3D)) (jm_isFeature_1 l_features (slot-value l_openGLFeatureFactory 'f_OPENGL_3D)))))))
  this)

    
(unless (fboundp 'jm_isAnyThreed_0) (cl-defgeneric jm_isAnyThreed_0 (this)))
(cl-defmethod jm_isAnyThreed_0 ((this OpenGLFeatureUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_anyThreed)))))


(JR.classPackage "OpenGLFeatureUtil" "org.allbinary.graphics.opengles")

