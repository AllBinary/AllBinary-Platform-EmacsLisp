;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot 
;;;;   
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.image.opengles

(defclass OpenGLESDeviceImageTranslate (OpenGLESImageTranslate)
  ((f_translateX :initform 0.0)
   (f_translateY :initform 0.0)
   (f_translateX2 :initform 0.0)
   (f_translateY2 :initform 0.0)))

(defun OpenGLESDeviceImageTranslate.jnew_0 ()
  (let ((this (make-instance 'OpenGLESDeviceImageTranslate)))
    (OpenGLESDeviceImageTranslate.jinit_0 this)
    this))

(defun OpenGLESDeviceImageTranslate.jinit_0 (this)
  (JR.superInit "OpenGLESImageTranslate" 0 this)
    (setf (slot-value this 'f_translateX) 0.0)
    (setf (slot-value this 'f_translateY) 0.0)
    (setf (slot-value this 'f_translateX2) 0.0)
    (setf (slot-value this 'f_translateY2) 0.0)
  this)

    
(unless (fboundp 'jm_translate_4) (cl-defgeneric jm_translate_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_translate_4 ((this OpenGLESDeviceImageTranslate) l_gl l_openGLESImage l_x l_y)
  (if (or (and l_openGLESImage (with-no-warnings (cl-next-method-p)) (cl-find-class 'OpenGLESImage) (not (JR.instanceOf l_openGLESImage 'OpenGLESImage)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_translate_3 (slot-value l_openGLESImage 'f_imageProcessor) l_gl (+ (JR.lexicalField this 'f_translateX) (* (slot-value (slot-value l_openGLESImage 'f_openGLESImageProperties) 'f_scaleX) l_x)) (+ (JR.lexicalField this 'f_translateY) (* (slot-value (slot-value l_openGLESImage 'f_openGLESImageProperties) 'f_scaleY) l_y)))))))

    
(unless (fboundp 'jm_translate2_2) (cl-defgeneric jm_translate2_2 (this p1 p2)))
(cl-defmethod jm_translate2_2 ((this OpenGLESDeviceImageTranslate) l_gl l_openGLESImage)
  (if (or (and l_openGLESImage (with-no-warnings (cl-next-method-p)) (cl-find-class 'OpenGLESImage) (not (JR.instanceOf l_openGLESImage 'OpenGLESImage)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_translate_3 (slot-value l_openGLESImage 'f_imageProcessor) l_gl (JR.lexicalField this 'f_translateX2) (JR.lexicalField this 'f_translateY2))))))
(JR.inheritStatics "OpenGLESDeviceImageTranslate" "OpenGLESImageTranslate")


(JR.classPackage "OpenGLESDeviceImageTranslate" "org.allbinary.image.opengles")

