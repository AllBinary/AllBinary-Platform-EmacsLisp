;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics

(defclass OpenGLBitmapFactory (PlatformBitmapBaseFactory)
  ((f_ARGB_8888 :initform nil)))

(defvar OpenGLBitmapFactory.jcell_instance :jnone)
(defun OpenGLBitmapFactory.jstatic_instance ()
  (when (eq OpenGLBitmapFactory.jcell_instance :jnone) (setq OpenGLBitmapFactory.jcell_instance nil) (setq OpenGLBitmapFactory.jcell_instance (OpenGLBitmapFactory.jnew_0)))
  OpenGLBitmapFactory.jcell_instance)
(defun OpenGLBitmapFactory.jset_instance (value) (setq OpenGLBitmapFactory.jcell_instance value))
(gv-define-simple-setter OpenGLBitmapFactory.jstatic_instance OpenGLBitmapFactory.jset_instance)

(defun OpenGLBitmapFactory.jnew_0 ()
  (let ((this (make-instance 'OpenGLBitmapFactory)))
    (OpenGLBitmapFactory.jinit_0 this)
    this))

(defun OpenGLBitmapFactory.jinit_0 (this)
  (JR.superInit "PlatformBitmapBaseFactory" 0 this)
    (setf (slot-value this 'f_ARGB_8888) (OpenGLBitmapConfig.jnew_1 (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  this)

    
(defun OpenGLBitmapFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLBitmapFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_createBitmap_3) (cl-defgeneric jm_createBitmap_3 (this p1 p2 p3)))
(cl-defmethod jm_createBitmap_3 ((this OpenGLBitmapFactory) l_width l_height l_config)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLBitmap.jnew_1 (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))))))

    
(unless (fboundp 'jm_decodeStream_1) (cl-defgeneric jm_decodeStream_1 (this p1)))
(cl-defmethod jm_decodeStream_1 ((this OpenGLBitmapFactory) l_inputStream)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLBitmap.jnew_1 (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))))))

    
(unless (fboundp 'jm_createBitmap_1) (cl-defgeneric jm_createBitmap_1 (this p1)))
(cl-defmethod jm_createBitmap_1 ((this OpenGLBitmapFactory) l_image)
  (if (or (and l_image (with-no-warnings (cl-next-method-p)) (cl-find-class 'Image) (not (JR.instanceOf l_image 'Image)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLBitmap.jnew_1 (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))))))
(JR.inheritStatics "OpenGLBitmapFactory" "PlatformBitmapBaseFactory")


(JR.classPackage "OpenGLBitmapFactory" "org.allbinary.graphics")

