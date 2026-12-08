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

(defclass BufferedImageInfo (JObject)
  ((f_width :initform 0)
   (f_height :initform 0)
   (f_type :initform 0)))

    
(defun BufferedImageInfo.jnew_3 (l_width l_height l_type)
  (let ((this (make-instance 'BufferedImageInfo)))
    (BufferedImageInfo.jinit_3 this l_width l_height l_type)
    this))

(defun BufferedImageInfo.jinit_3 (this l_width l_height l_type)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_width) l_width)
        (setf (JR.lexicalField this 'f_height) l_height)
        (setf (JR.lexicalField this 'f_type) l_type)))
  this)

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this BufferedImageInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_width)))))

    
(unless (fboundp 'jm_setWidth_1) (cl-defgeneric jm_setWidth_1 (this p1)))
(cl-defmethod jm_setWidth_1 ((this BufferedImageInfo) l_width)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_width) l_width))))

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this BufferedImageInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_height)))))

    
(unless (fboundp 'jm_setHeight_1) (cl-defgeneric jm_setHeight_1 (this p1)))
(cl-defmethod jm_setHeight_1 ((this BufferedImageInfo) l_height)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_height) l_height))))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this BufferedImageInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_type)))))

    
(unless (fboundp 'jm_setType_1) (cl-defgeneric jm_setType_1 (this p1)))
(cl-defmethod jm_setType_1 ((this BufferedImageInfo) l_type)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_type) l_type))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BufferedImageInfo))
  (let (l_commonLabels l_stringBuffer)
    (cl-block jreturn
        (setf l_commonLabels (CommonLabels.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "BufferedImageInfo -")
        (jm_append_1 l_stringBuffer (slot-value l_commonLabels 'f_WIDTH_LABEL))
        (jm_appendint_1 l_stringBuffer (jm_getWidth_0 this))
        (jm_append_1 l_stringBuffer (slot-value l_commonLabels 'f_HEIGHT_LABEL))
        (jm_appendint_1 l_stringBuffer (jm_getHeight_0 this))
        (jm_append_1 l_stringBuffer " Type: ")
        (jm_appendint_1 l_stringBuffer (jm_getType_0 this))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "BufferedImageInfo" "org.allbinary.media.image.cache")

