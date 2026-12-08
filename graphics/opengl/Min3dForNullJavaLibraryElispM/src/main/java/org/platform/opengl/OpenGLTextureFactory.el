;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.platform.opengl

(defclass OpenGLTextureFactory (PlatformTextureBaseFactory)
  ((f_gluUtils :initform nil)))

(defvar OpenGLTextureFactory.jcell_instance :jnone)
(defun OpenGLTextureFactory.jstatic_instance ()
  (when (eq OpenGLTextureFactory.jcell_instance :jnone) (setq OpenGLTextureFactory.jcell_instance nil) (setq OpenGLTextureFactory.jcell_instance (OpenGLTextureFactory.jnew_0)))
  OpenGLTextureFactory.jcell_instance)
(defun OpenGLTextureFactory.jset_instance (value) (setq OpenGLTextureFactory.jcell_instance value))
(gv-define-simple-setter OpenGLTextureFactory.jstatic_instance OpenGLTextureFactory.jset_instance)

    
(defun OpenGLTextureFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLTextureFactory.jstatic_instance)))))

    
(defun OpenGLTextureFactory.jnew_0 ()
  (let ((this (make-instance 'OpenGLTextureFactory)))
    (OpenGLTextureFactory.jinit_0 this)
    this))

(defun OpenGLTextureFactory.jinit_0 (this)
  (JR.superInit "PlatformTextureBaseFactory" 0 this)
    (setf (slot-value this 'f_gluUtils) (OpenGLGLUUtils.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_load_6) (cl-defgeneric jm_load_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_load_6 ((this OpenGLTextureFactory) l_gl l_target l_level l_image l_border l_flip)
  (if (or (and l_image (with-no-warnings (cl-next-method-p)) (cl-find-class 'Image) (not (JR.instanceOf l_image 'Image)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException"))))))
(JR.inheritStatics "OpenGLTextureFactory" "PlatformTextureBaseFactory")


(JR.classPackage "OpenGLTextureFactory" "org.platform.opengl")

