;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.platform.opengl

(defclass OpenGLGLUUtils (JObject)
  ())

(defvar OpenGLGLUUtils.jcell_instance :jnone)
(defun OpenGLGLUUtils.jstatic_instance ()
  (when (eq OpenGLGLUUtils.jcell_instance :jnone) (setq OpenGLGLUUtils.jcell_instance nil) (setq OpenGLGLUUtils.jcell_instance (OpenGLGLUUtils.jnew_0)))
  OpenGLGLUUtils.jcell_instance)
(defun OpenGLGLUUtils.jset_instance (value) (setq OpenGLGLUUtils.jcell_instance value))
(gv-define-simple-setter OpenGLGLUUtils.jstatic_instance OpenGLGLUUtils.jset_instance)

(defun OpenGLGLUUtils.jnew_0 ()
  (let ((this (make-instance 'OpenGLGLUUtils)))
    (OpenGLGLUUtils.jinit_0 this)
    this))

(defun OpenGLGLUUtils.jinit_0 (this)
  this)

    
(defun OpenGLGLUUtils.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLGLUUtils.jstatic_instance)))))

    
(unless (fboundp 'jm_makeByteBuffer_2) (cl-defgeneric jm_makeByteBuffer_2 (this p1 p2)))
(cl-defmethod jm_makeByteBuffer_2 ((this OpenGLGLUUtils) l_bmp l_flip)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(JR.defmethod jm_texImage2D_8 ((this OpenGLGLUUtils) l_gl l_glVersion l_target l_level l_generateMipMap l_openGLESImage l_border l_flip)
  (JR.overload (list
    (list (lambda ( l_gl l_glVersion l_target l_level l_generateMipMap l_openGLESImage l_border l_flip) 
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException"))))) (list "L:GL10" "S" "I" "I" "Z" "L:OpenGLESImage" "I" "Z"))
    (list (lambda ( l_gl l_glVersion l_target l_level l_generateMipMap l_bitmap l_border l_flip) 
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException"))))) (list "L:GL10" "S" "I" "I" "Z" "L:OpenGLBitmap" "I" "Z"))) l_gl l_glVersion l_target l_level l_generateMipMap l_openGLESImage l_border l_flip))

    

(JR.classPackage "OpenGLGLUUtils" "org.platform.opengl")

