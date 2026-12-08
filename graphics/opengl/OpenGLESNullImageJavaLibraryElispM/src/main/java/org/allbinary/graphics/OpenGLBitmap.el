;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics

(defclass OpenGLBitmap (PlatformBitmapBase)
  ((f_bitmap :initform nil)))

    
(defun OpenGLBitmap.jnew_1 (l_bitmap)
  (let ((this (make-instance 'OpenGLBitmap)))
    (OpenGLBitmap.jinit_1 this l_bitmap)
    this))

(defun OpenGLBitmap.jinit_1 (this l_bitmap)
  (JR.superInit "PlatformBitmapBase" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_bitmap) l_bitmap)))
  this)

    
(unless (fboundp 'jm_getPixels_7) (cl-defgeneric jm_getPixels_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_getPixels_7 ((this OpenGLBitmap) l_pixels l_offset l_stride l_x l_y l_width l_height)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setPixels_7) (cl-defgeneric jm_setPixels_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_setPixels_7 ((this OpenGLBitmap) l_pixels l_offset l_stride l_x l_y l_width l_height)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_recycle_0) (cl-defgeneric jm_recycle_0 (this)))
(cl-defmethod jm_recycle_0 ((this OpenGLBitmap))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "OpenGLBitmap" "PlatformBitmapBase")


(JR.classPackage "OpenGLBitmap" "org.allbinary.graphics")

