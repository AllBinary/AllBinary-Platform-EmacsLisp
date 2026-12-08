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
;;;; package org.allbinary.image.opengles

(defclass OpenGLImageFactory (JObject)
  ())

(defvar OpenGLImageFactory.jcell_NULL_OPENGL_IMAGE_FACTORY :jnone)
(defun OpenGLImageFactory.jstatic_NULL_OPENGL_IMAGE_FACTORY ()
  (when (eq OpenGLImageFactory.jcell_NULL_OPENGL_IMAGE_FACTORY :jnone) (setq OpenGLImageFactory.jcell_NULL_OPENGL_IMAGE_FACTORY nil) (setq OpenGLImageFactory.jcell_NULL_OPENGL_IMAGE_FACTORY (OpenGLImageFactory.jnew_0)))
  OpenGLImageFactory.jcell_NULL_OPENGL_IMAGE_FACTORY)
(defun OpenGLImageFactory.jset_NULL_OPENGL_IMAGE_FACTORY (value) (setq OpenGLImageFactory.jcell_NULL_OPENGL_IMAGE_FACTORY value))
(gv-define-simple-setter OpenGLImageFactory.jstatic_NULL_OPENGL_IMAGE_FACTORY OpenGLImageFactory.jset_NULL_OPENGL_IMAGE_FACTORY)

(defun OpenGLImageFactory.jnew_0 ()
  (let ((this (make-instance 'OpenGLImageFactory)))
    (OpenGLImageFactory.jinit_0 this)
    this))

(defun OpenGLImageFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_3) (cl-defgeneric jm_getInstance_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstance_3 ((this OpenGLImageFactory) l_image l_bitmapFactory l_textureFactory)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "OpenGLImageFactory" "org.allbinary.image.opengles")

