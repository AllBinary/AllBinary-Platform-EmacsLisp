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

(defclass OpenGLImageUtilBase (JObject)
  ())

(defun OpenGLImageUtilBase.jnew_0 ()
  (let ((this (make-instance 'OpenGLImageUtilBase)))
    (OpenGLImageUtilBase.jinit_0 this)
    this))

(defun OpenGLImageUtilBase.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_paint_3) (cl-defgeneric jm_paint_3 (this p1 p2 p3)))
(cl-defmethod jm_paint_3 ((this OpenGLImageUtilBase) l_alphaBitmap l_originalBitmap l_index)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_paint_4) (cl-defgeneric jm_paint_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paint_4 ((this OpenGLImageUtilBase) l_colorBitmap l_originalBitmap l_alpha l_basicColor)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_createImage_1) (cl-defgeneric jm_createImage_1 (this p1)))
(cl-defmethod jm_createImage_1 ((this OpenGLImageUtilBase) l_name)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_createImageFromInputStream_1) (cl-defgeneric jm_createImageFromInputStream_1 (this p1)))
(cl-defmethod jm_createImageFromInputStream_1 ((this OpenGLImageUtilBase) l_inputStream)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "OpenGLImageUtilBase" "org.allbinary.image.opengles")

