;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.device

(defclass OpenGLESNullGraphicsFactory (JObject)
  ())

(defvar OpenGLESNullGraphicsFactory.jcell_instance :jnone)
(defun OpenGLESNullGraphicsFactory.jstatic_instance ()
  (when (eq OpenGLESNullGraphicsFactory.jcell_instance :jnone) (setq OpenGLESNullGraphicsFactory.jcell_instance nil) (setq OpenGLESNullGraphicsFactory.jcell_instance (OpenGLESGraphics.jnew_0)))
  OpenGLESNullGraphicsFactory.jcell_instance)
(defun OpenGLESNullGraphicsFactory.jset_instance (value) (setq OpenGLESNullGraphicsFactory.jcell_instance value))
(gv-define-simple-setter OpenGLESNullGraphicsFactory.jstatic_instance OpenGLESNullGraphicsFactory.jset_instance)

(defun OpenGLESNullGraphicsFactory.jnew_0 ()
  (let ((this (make-instance 'OpenGLESNullGraphicsFactory)))
    (OpenGLESNullGraphicsFactory.jinit_0 this)
    this))

(defun OpenGLESNullGraphicsFactory.jinit_0 (this)
  this)

    
(defun OpenGLESNullGraphicsFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLESNullGraphicsFactory.jstatic_instance)))))


(JR.classPackage "OpenGLESNullGraphicsFactory" "org.allbinary.device")

