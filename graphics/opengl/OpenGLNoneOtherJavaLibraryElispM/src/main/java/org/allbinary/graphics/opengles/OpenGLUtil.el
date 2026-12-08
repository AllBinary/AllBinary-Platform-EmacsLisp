;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.opengles

(defclass OpenGLUtil (JObject)
  ())

(defvar OpenGLUtil.jcell_instance :jnone)
(defun OpenGLUtil.jstatic_instance ()
  (when (eq OpenGLUtil.jcell_instance :jnone) (setq OpenGLUtil.jcell_instance nil) (setq OpenGLUtil.jcell_instance (OpenGLUtil.jnew_0)))
  OpenGLUtil.jcell_instance)
(defun OpenGLUtil.jset_instance (value) (setq OpenGLUtil.jcell_instance value))
(gv-define-simple-setter OpenGLUtil.jstatic_instance OpenGLUtil.jset_instance)

(defun OpenGLUtil.jnew_0 ()
  (let ((this (make-instance 'OpenGLUtil)))
    (OpenGLUtil.jinit_0 this)
    this))

(defun OpenGLUtil.jinit_0 (this)
  this)

    
(defun OpenGLUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_addImage_1) (cl-defgeneric jm_addImage_1 (this p1)))
(cl-defmethod jm_addImage_1 ((this OpenGLUtil) l_image)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn l_image))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this OpenGLUtil))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_addRunnable_1) (cl-defgeneric jm_addRunnable_1 (this p1)))
(cl-defmethod jm_addRunnable_1 ((this OpenGLUtil) l_runnable)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "OpenGLUtil" "org.allbinary.graphics.opengles")

