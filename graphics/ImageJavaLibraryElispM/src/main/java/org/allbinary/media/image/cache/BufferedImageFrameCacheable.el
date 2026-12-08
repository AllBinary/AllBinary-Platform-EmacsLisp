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

(defclass BufferedImageFrameCacheable (JObject)
  ((f_frame :initform nil)
   (f_bufferedImage :initform nil)))

(JR.registerInterfaces (quote BufferedImageFrameCacheable) (quote (CacheableInterface )))

    
(defun BufferedImageFrameCacheable.jnew_2 (l_bufferedImage l_frame)
  (let ((this (make-instance 'BufferedImageFrameCacheable)))
    (BufferedImageFrameCacheable.jinit_2 this l_bufferedImage l_frame)
    this))

(defun BufferedImageFrameCacheable.jinit_2 (this l_bufferedImage l_frame)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_frame) l_frame)
        (jm_setBufferedImage_1 this l_bufferedImage)))
  this)

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this BufferedImageFrameCacheable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_frame)))))

    
(unless (fboundp 'jm_getBufferedImage_0) (cl-defgeneric jm_getBufferedImage_0 (this)))
(cl-defmethod jm_getBufferedImage_0 ((this BufferedImageFrameCacheable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_bufferedImage)))))

    
(unless (fboundp 'jm_setBufferedImage_1) (cl-defgeneric jm_setBufferedImage_1 (this p1)))
(cl-defmethod jm_setBufferedImage_1 ((this BufferedImageFrameCacheable) l_bufferedImage)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_bufferedImage) l_bufferedImage))))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this BufferedImageFrameCacheable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_frame)))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this BufferedImageFrameCacheable) l_frame)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_frame) l_frame))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BufferedImageFrameCacheable))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.className this))
        (jm_append_1 l_stringBuffer " Frame: ")
        (jm_appendlong_1 l_stringBuffer (jm_getFrame_0 this))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "BufferedImageFrameCacheable" "CacheableInterface")


(JR.classPackage "BufferedImageFrameCacheable" "org.allbinary.media.image.cache")

