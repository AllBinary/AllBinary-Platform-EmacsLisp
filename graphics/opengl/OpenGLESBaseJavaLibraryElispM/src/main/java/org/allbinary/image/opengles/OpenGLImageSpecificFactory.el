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

(defclass OpenGLImageSpecificFactory (JObject)
  ((f_imageFactory :initform nil)
   (f_updating :initform nil)))

(defvar OpenGLImageSpecificFactory.jcell_instance :jnone)
(defun OpenGLImageSpecificFactory.jstatic_instance ()
  (when (eq OpenGLImageSpecificFactory.jcell_instance :jnone) (setq OpenGLImageSpecificFactory.jcell_instance nil) (setq OpenGLImageSpecificFactory.jcell_instance (OpenGLImageSpecificFactory.jnew_0)))
  OpenGLImageSpecificFactory.jcell_instance)
(defun OpenGLImageSpecificFactory.jset_instance (value) (setq OpenGLImageSpecificFactory.jcell_instance value))
(gv-define-simple-setter OpenGLImageSpecificFactory.jstatic_instance OpenGLImageSpecificFactory.jset_instance)

(defun OpenGLImageSpecificFactory.jnew_0 ()
  (let ((this (make-instance 'OpenGLImageSpecificFactory)))
    (OpenGLImageSpecificFactory.jinit_0 this)
    this))

(defun OpenGLImageSpecificFactory.jinit_0 (this)
    (setf (slot-value this 'f_imageFactory) (OpenGLImageFactory.jstatic_NULL_OPENGL_IMAGE_FACTORY))
    (setf (slot-value this 'f_updating) nil)
  this)

    
(defun OpenGLImageSpecificFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLImageSpecificFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_setImageFactory_1) (cl-defgeneric jm_setImageFactory_1 (this p1)))
(cl-defmethod jm_setImageFactory_1 ((this OpenGLImageSpecificFactory) l_imageFactory)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageFactory) l_imageFactory)
        (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Selected Image Factory: ") (jm_toString_1 (StringUtil.jm_getInstance_0) (JR.lexicalField this 'f_imageFactory)))) this "setImageFactory"))))

    
(unless (fboundp 'jm_getImageFactory_0) (cl-defgeneric jm_getImageFactory_0 (this)))
(cl-defmethod jm_getImageFactory_0 ((this OpenGLImageSpecificFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageFactory)))))


(JR.classPackage "OpenGLImageSpecificFactory" "org.allbinary.image.opengles")

