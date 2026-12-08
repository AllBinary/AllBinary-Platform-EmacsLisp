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
;;;; package org.allbinary.media.image.cache

(defclass BufferedImageCacheable (JObject)
  ((f_key :initform nil)
   (f_bufferedImage :initform nil)))

(JR.registerInterfaces (quote BufferedImageCacheable) (quote (CacheableInterface )))

    
(defun BufferedImageCacheable.jnew_1 (l_key)
  (let ((this (make-instance 'BufferedImageCacheable)))
    (BufferedImageCacheable.jinit_1 this l_key)
    this))

(defun BufferedImageCacheable.jinit_1 (this l_key)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_key) l_key)
        (jm_setBufferedImage_1 this (BufferedImage.jnew_3 (jm_getWidth_0 l_key) (jm_getHeight_0 l_key) (jm_getType_0 l_key)))))
  this)

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this BufferedImageCacheable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_key)))))

    
(unless (fboundp 'jm_getBufferedImage_0) (cl-defgeneric jm_getBufferedImage_0 (this)))
(cl-defmethod jm_getBufferedImage_0 ((this BufferedImageCacheable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_bufferedImage)))))

    
(unless (fboundp 'jm_setBufferedImage_1) (cl-defgeneric jm_setBufferedImage_1 (this p1)))
(cl-defmethod jm_setBufferedImage_1 ((this BufferedImageCacheable) l_bufferedImage)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_bufferedImage) l_bufferedImage))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BufferedImageCacheable))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.className this))
        (jm_append_1 l_stringBuffer " ")
        (jm_append_1 l_stringBuffer (JR.toString (jm_getKey_0 this)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "BufferedImageCacheable" "CacheableInterface")


(JR.classPackage "BufferedImageCacheable" "org.allbinary.media.image.cache")

