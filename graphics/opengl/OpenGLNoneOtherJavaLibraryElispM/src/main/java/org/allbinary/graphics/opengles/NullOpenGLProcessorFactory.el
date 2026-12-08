;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.opengles

(defclass NullOpenGLProcessorFactory (JObject)
  ())

(defvar NullOpenGLProcessorFactory.jcell_instance :jnone)
(defun NullOpenGLProcessorFactory.jstatic_instance ()
  (when (eq NullOpenGLProcessorFactory.jcell_instance :jnone) (setq NullOpenGLProcessorFactory.jcell_instance nil) (setq NullOpenGLProcessorFactory.jcell_instance (OpenGLProcessor.jnew_0)))
  NullOpenGLProcessorFactory.jcell_instance)
(defun NullOpenGLProcessorFactory.jset_instance (value) (setq NullOpenGLProcessorFactory.jcell_instance value))
(gv-define-simple-setter NullOpenGLProcessorFactory.jstatic_instance NullOpenGLProcessorFactory.jset_instance)

(defun NullOpenGLProcessorFactory.jnew_0 ()
  (let ((this (make-instance 'NullOpenGLProcessorFactory)))
    (NullOpenGLProcessorFactory.jinit_0 this)
    this))

(defun NullOpenGLProcessorFactory.jinit_0 (this)
  this)

    
(defun NullOpenGLProcessorFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullOpenGLProcessorFactory.jstatic_instance)))))


(JR.classPackage "NullOpenGLProcessorFactory" "org.allbinary.graphics.opengles")

