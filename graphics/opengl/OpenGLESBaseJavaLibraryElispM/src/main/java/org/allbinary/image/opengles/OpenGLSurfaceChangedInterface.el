;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.image.opengles

(defclass OpenGLSurfaceChangedInterface (JObject)
  ())

(defun OpenGLSurfaceChangedInterface.jnew_0 ()
  (let ((this (make-instance 'OpenGLSurfaceChangedInterface)))
    (OpenGLSurfaceChangedInterface.jinit_0 this)
    this))

(defun OpenGLSurfaceChangedInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this OpenGLSurfaceChangedInterface) l_gl)
  (JR.throw (JR.newException "AbstractMethodError" "set")))


(JR.classPackage "OpenGLSurfaceChangedInterface" "org.allbinary.image.opengles")

