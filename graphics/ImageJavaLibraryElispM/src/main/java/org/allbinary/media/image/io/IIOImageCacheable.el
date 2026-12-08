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
;;;; package org.allbinary.media.image.io

(defclass IIOImageCacheable (JObject)
  ((f_key :initform nil)
   (f_iioImage :initform nil)))

(JR.registerInterfaces (quote IIOImageCacheable) (quote (CacheableInterface )))

    
(defun IIOImageCacheable.jnew_1 (l_key)
  (let ((this (make-instance 'IIOImageCacheable)))
    (IIOImageCacheable.jinit_1 this l_key)
    this))

(defun IIOImageCacheable.jinit_1 (this l_key)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_key) l_key)))
  this)

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this IIOImageCacheable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_key)))))

    
(unless (fboundp 'jm_setBufferedImage_1) (cl-defgeneric jm_setBufferedImage_1 (this p1)))
(cl-defmethod jm_setBufferedImage_1 ((this IIOImageCacheable) l_bufferedImage)
  (let ()
    (cl-block jreturn
        (jm_setIioImage_1 this (IIOImage.jnew_3 l_bufferedImage nil nil)))))

    
(unless (fboundp 'jm_getIioImage_0) (cl-defgeneric jm_getIioImage_0 (this)))
(cl-defmethod jm_getIioImage_0 ((this IIOImageCacheable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_iioImage)))))

    
(unless (fboundp 'jm_setIioImage_1) (cl-defgeneric jm_setIioImage_1 (this p1)))
(cl-defmethod jm_setIioImage_1 ((this IIOImageCacheable) l_iioImage)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_iioImage) l_iioImage))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this IIOImageCacheable))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.className this))
        (jm_append_1 l_stringBuffer " Reusable IIOImage")
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "IIOImageCacheable" "CacheableInterface")


(JR.classPackage "IIOImageCacheable" "org.allbinary.media.image.io")

