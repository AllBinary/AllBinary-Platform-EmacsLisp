;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.platform.opengl

(defclass OpenGLGLU (JObject)
  ())

(defvar OpenGLGLU.jcell_instance :jnone)
(defun OpenGLGLU.jstatic_instance ()
  (when (eq OpenGLGLU.jcell_instance :jnone) (setq OpenGLGLU.jcell_instance nil) (setq OpenGLGLU.jcell_instance (OpenGLGLU.jnew_0)))
  OpenGLGLU.jcell_instance)
(defun OpenGLGLU.jset_instance (value) (setq OpenGLGLU.jcell_instance value))
(gv-define-simple-setter OpenGLGLU.jstatic_instance OpenGLGLU.jset_instance)

(defun OpenGLGLU.jnew_0 ()
  (let ((this (make-instance 'OpenGLGLU)))
    (OpenGLGLU.jinit_0 this)
    this))

(defun OpenGLGLU.jinit_0 (this)
  this)

    
(defun OpenGLGLU.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLGLU.jstatic_instance)))))

    
(unless (fboundp 'jm_gluLookAt_10) (cl-defgeneric jm_gluLookAt_10 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10)))
(cl-defmethod jm_gluLookAt_10 ((this OpenGLGLU) l_gl l_eyeX l_eyeY l_eyeZ l_centerX l_centerY l_centerZ l_upX l_upY l_upZ)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_gluProject_12) (cl-defgeneric jm_gluProject_12 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12)))
(cl-defmethod jm_gluProject_12 ((this OpenGLGLU) l_gl l_objX l_objY l_objZ l_model l_modelOffset l_project l_projectOffset l_view l_viewOffset l_win l_winOffset)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_gluUnProject_12) (cl-defgeneric jm_gluUnProject_12 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12)))
(cl-defmethod jm_gluUnProject_12 ((this OpenGLGLU) l_gl l_winX l_winY l_winZ l_model l_modelOffset l_project l_projectOffset l_view l_viewOffset l_obj l_objOffset)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_glFrustumf_7) (cl-defgeneric jm_glFrustumf_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_glFrustumf_7 ((this OpenGLGLU) l_gl l_lt l_rt l_btm l_top l_zNear l_zFar)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "OpenGLGLU" "org.platform.opengl")

