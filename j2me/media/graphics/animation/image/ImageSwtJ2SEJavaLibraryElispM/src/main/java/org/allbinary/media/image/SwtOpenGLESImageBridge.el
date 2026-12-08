;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.image

; Shares image operations between the SWT and OpenGL implementations. 
(defclass SwtOpenGLESImageBridge (JObject)
  ())

    
(defun SwtOpenGLESImageBridge.jnew_0 ()
  (let ((this (make-instance 'SwtOpenGLESImageBridge)))
    (SwtOpenGLESImageBridge.jinit_0 this)
    this))

(defun SwtOpenGLESImageBridge.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun SwtOpenGLESImageBridge.jm_addImage_2 (l_util l_image)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_addImage_1 l_util l_image)))))

    
(defun SwtOpenGLESImageBridge.jm_isCustomScaling_2 (l_util l_image)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isCustomScaling_1 l_util l_image)))))

    
(defun SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 (l_image)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn l_image))))

    
(defun SwtOpenGLESImageBridge.jm_getBitmapImage_1 (l_image)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getImage_0 (slot-value l_image 'f_openGLBitmap))))))

    
(defun SwtOpenGLESImageBridge.jm_asImage_1 (l_image)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn l_image))))


(JR.classPackage "SwtOpenGLESImageBridge" "org.allbinary.media.image")

