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

(defclass OpenGLOptions (JObject)
  ())

(defun OpenGLOptions.jnew_0 ()
  (let ((this (make-instance 'OpenGLOptions)))
    (OpenGLOptions.jinit_0 this)
    this))

(defun OpenGLOptions.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this OpenGLOptions))
  (let (l_openGLFeatureFactory l_openGLMultipleList l_openGLVersionSelectorMultipleList l_openGLImageColorMultipleList)
    (cl-block jreturn
        (setf l_openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value l_openGLFeatureFactory 'f_OPENGL_OPTIONS))
            (progn
            (setf l_openGLMultipleList (BasicArrayListD.jnew_0))
            (jm_add_1 l_openGLMultipleList (slot-value l_openGLFeatureFactory 'f_OPENGL))
            (jm_add_2 (GameFeatureChoiceGroups.jm_getMultipleInstance_0) "OpenGL (Complete Restart)" l_openGLMultipleList)
            (setf l_openGLVersionSelectorMultipleList (BasicArrayListD.jnew_0))
            (jm_add_1 l_openGLVersionSelectorMultipleList (slot-value l_openGLFeatureFactory 'f_OPENGL_AUTO_SELECT))
            (jm_add_1 l_openGLVersionSelectorMultipleList (slot-value l_openGLFeatureFactory 'f_OPENGL_MINIMUM))
            (jm_add_2 (GameFeatureChoiceGroups.jm_getExclusiveInstance_0) "OpenGL Version Selector" l_openGLVersionSelectorMultipleList)
            (setf l_openGLImageColorMultipleList (BasicArrayListD.jnew_0))
            (jm_add_1 l_openGLImageColorMultipleList (slot-value l_openGLFeatureFactory 'f_IMAGE_COLOR_DEPTH_4444))
            (jm_add_1 l_openGLImageColorMultipleList (slot-value l_openGLFeatureFactory 'f_IMAGE_COLOR_DEPTH_8888))
            (jm_add_2 (GameFeatureChoiceGroups.jm_getExclusiveInstance_0) "OpenGL Image Color RGBA" l_openGLImageColorMultipleList))))))


(JR.classPackage "OpenGLOptions" "org.allbinary.graphics.opengles")

