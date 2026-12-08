;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.device

(defclass OpenGLESGraphicsFactory (JObject)
  ())

(defun OpenGLESGraphicsFactory.jnew_0 ()
  (let ((this (make-instance 'OpenGLESGraphicsFactory)))
    (OpenGLESGraphicsFactory.jinit_0 this)
    this))

(defun OpenGLESGraphicsFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getOpenGLESGraphicsInstance_0) (cl-defgeneric jm_getOpenGLESGraphicsInstance_0 (this)))
(cl-defmethod jm_getOpenGLESGraphicsInstance_0 ((this OpenGLESGraphicsFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLESNullGraphicsFactory.jm_getInstance_0)))))


(JR.classPackage "OpenGLESGraphicsFactory" "org.allbinary.device")

