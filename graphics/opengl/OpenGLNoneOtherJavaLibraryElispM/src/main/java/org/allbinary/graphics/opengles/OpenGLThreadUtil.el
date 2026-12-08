;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.opengles

(defclass OpenGLThreadUtil (JObject)
  ())

(defvar OpenGLThreadUtil.jcell_instance :jnone)
(defun OpenGLThreadUtil.jstatic_instance ()
  (when (eq OpenGLThreadUtil.jcell_instance :jnone) (setq OpenGLThreadUtil.jcell_instance nil) (setq OpenGLThreadUtil.jcell_instance (OpenGLThreadUtil.jnew_0)))
  OpenGLThreadUtil.jcell_instance)
(defun OpenGLThreadUtil.jset_instance (value) (setq OpenGLThreadUtil.jcell_instance value))
(gv-define-simple-setter OpenGLThreadUtil.jstatic_instance OpenGLThreadUtil.jset_instance)

(defun OpenGLThreadUtil.jnew_0 ()
  (let ((this (make-instance 'OpenGLThreadUtil)))
    (OpenGLThreadUtil.jinit_0 this)
    this))

(defun OpenGLThreadUtil.jinit_0 (this)
  this)

    
(defun OpenGLThreadUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLThreadUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this OpenGLThreadUtil) l_glSurfaceView)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onPause_0) (cl-defgeneric jm_onPause_0 (this)))
(cl-defmethod jm_onPause_0 ((this OpenGLThreadUtil))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onResume_0) (cl-defgeneric jm_onResume_0 (this)))
(cl-defmethod jm_onResume_0 ((this OpenGLThreadUtil))
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "OpenGLThreadUtil" "org.allbinary.graphics.opengles")

