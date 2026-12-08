;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.platform.graphics

(defclass OpenGLImageUtil (OpenGLImageUtilBase)
  ())

(defvar OpenGLImageUtil.jcell_instance :jnone)
(defun OpenGLImageUtil.jstatic_instance ()
  (when (eq OpenGLImageUtil.jcell_instance :jnone) (setq OpenGLImageUtil.jcell_instance nil) (setq OpenGLImageUtil.jcell_instance (OpenGLImageUtil.jnew_0)))
  OpenGLImageUtil.jcell_instance)
(defun OpenGLImageUtil.jset_instance (value) (setq OpenGLImageUtil.jcell_instance value))
(gv-define-simple-setter OpenGLImageUtil.jstatic_instance OpenGLImageUtil.jset_instance)

(defun OpenGLImageUtil.jnew_0 ()
  (let ((this (make-instance 'OpenGLImageUtil)))
    (OpenGLImageUtil.jinit_0 this)
    this))

(defun OpenGLImageUtil.jinit_0 (this)
  (JR.superInit "OpenGLImageUtilBase" 0 this)
  this)

    
(defun OpenGLImageUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLImageUtil.jstatic_instance)))))
(JR.inheritStatics "OpenGLImageUtil" "OpenGLImageUtilBase")


(JR.classPackage "OpenGLImageUtil" "org.platform.graphics")

