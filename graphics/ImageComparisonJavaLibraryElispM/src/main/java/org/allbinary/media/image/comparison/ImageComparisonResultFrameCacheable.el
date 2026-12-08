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
;;;; package org.allbinary.media.image.comparison

(defclass ImageComparisonResultFrameCacheable (JObject)
  ((f_frame :initform nil)
   (f_imageComparisonResult :initform nil)))

(JR.registerInterfaces (quote ImageComparisonResultFrameCacheable) (quote (CacheableInterface )))

    
(defun ImageComparisonResultFrameCacheable.jnew_2 (l_imageComparisonResult l_frame)
  (let ((this (make-instance 'ImageComparisonResultFrameCacheable)))
    (ImageComparisonResultFrameCacheable.jinit_2 this l_imageComparisonResult l_frame)
    this))

(defun ImageComparisonResultFrameCacheable.jinit_2 (this l_imageComparisonResult l_frame)
    
    
  (let ()
    (cl-block jreturn
        (jm_setImageComparisonResult_1 this l_imageComparisonResult)
        (setf (JR.lexicalField this 'f_frame) l_frame)))
  this)

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this ImageComparisonResultFrameCacheable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_frame)))))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this ImageComparisonResultFrameCacheable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_frame)))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this ImageComparisonResultFrameCacheable) l_frame)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_frame) l_frame))))

    
(unless (fboundp 'jm_getImageComparisonResult_0) (cl-defgeneric jm_getImageComparisonResult_0 (this)))
(cl-defmethod jm_getImageComparisonResult_0 ((this ImageComparisonResultFrameCacheable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageComparisonResult)))))

    
(unless (fboundp 'jm_setImageComparisonResult_1) (cl-defgeneric jm_setImageComparisonResult_1 (this p1)))
(cl-defmethod jm_setImageComparisonResult_1 ((this ImageComparisonResultFrameCacheable) l_imageComparisonResult)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageComparisonResult) l_imageComparisonResult))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this ImageComparisonResultFrameCacheable))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.className this))
        (jm_append_1 l_stringBuffer " Frame: ")
        (jm_appendlong_1 l_stringBuffer (jm_getFrame_0 this))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "ImageComparisonResultFrameCacheable" "CacheableInterface")


(JR.classPackage "ImageComparisonResultFrameCacheable" "org.allbinary.media.image.comparison")

