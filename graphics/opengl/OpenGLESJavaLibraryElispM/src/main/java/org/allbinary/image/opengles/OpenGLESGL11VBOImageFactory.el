;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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

(defclass OpenGLESGL11VBOImageFactory (OpenGLImageFactory)
  ())

(defun OpenGLESGL11VBOImageFactory.jnew_0 ()
  (let ((this (make-instance 'OpenGLESGL11VBOImageFactory)))
    (OpenGLESGL11VBOImageFactory.jinit_0 this)
    this))

(defun OpenGLESGL11VBOImageFactory.jinit_0 (this)
  (JR.superInit "OpenGLImageFactory" 0 this)
  this)

    
(unless (fboundp 'jm_getInstance_3) (cl-defgeneric jm_getInstance_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstance_3 ((this OpenGLESGL11VBOImageFactory) l_image l_bitmapFactory l_textureFactory)
  (if (or (and l_image (with-no-warnings (cl-next-method-p)) (cl-find-class 'Image) (not (JR.instanceOf l_image 'Image))) (and l_bitmapFactory (with-no-warnings (cl-next-method-p)) (cl-find-class 'PlatformBitmapBaseFactory) (not (JR.instanceOf l_bitmapFactory 'PlatformBitmapBaseFactory))) (and l_textureFactory (with-no-warnings (cl-next-method-p)) (cl-find-class 'PlatformTextureBaseFactory) (not (JR.instanceOf l_textureFactory 'PlatformTextureBaseFactory)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLESGL10Image.jnew_3 l_image l_bitmapFactory l_textureFactory))))))
(JR.inheritStatics "OpenGLESGL11VBOImageFactory" "OpenGLImageFactory")


(JR.classPackage "OpenGLESGL11VBOImageFactory" "org.allbinary.image.opengles")

