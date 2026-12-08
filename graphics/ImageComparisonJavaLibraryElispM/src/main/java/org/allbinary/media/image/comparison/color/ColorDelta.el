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
;;;; package org.allbinary.media.image.comparison.color

(defclass ColorDelta (JObject)
  ((f_rgb1 :initform 0)
   (f_rgb2 :initform 0)
   (f_key :initform nil)))

(JR.registerInterfaces (quote ColorDelta) (quote (CacheableInterface )))

    
(defun ColorDelta.jnew_2 (l_rgb1 l_rgb2)
  (let ((this (make-instance 'ColorDelta)))
    (ColorDelta.jinit_2 this l_rgb1 l_rgb2)
    this))

(defun ColorDelta.jinit_2 (this l_rgb1 l_rgb2)
    
    
    
  (let ()
    (cl-block jreturn
        (jm_setRgb1_1 this l_rgb1)
        (jm_setRgb2_1 this l_rgb2)
        (setf (JR.lexicalField this 'f_key) (ColorDelta.jm_getKey_2 l_rgb1 l_rgb2))))
  this)

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this ColorDelta))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_key)))))

    
(defun ColorDelta.jm_getKey_2 (l_rgb1 l_rgb2)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.str l_rgb1)) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) (JR.str l_rgb2)))))))

    
(unless (fboundp 'jm_getRgb1_0) (cl-defgeneric jm_getRgb1_0 (this)))
(cl-defmethod jm_getRgb1_0 ((this ColorDelta))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rgb1)))))

    
(unless (fboundp 'jm_setRgb1_1) (cl-defgeneric jm_setRgb1_1 (this p1)))
(cl-defmethod jm_setRgb1_1 ((this ColorDelta) l_rgb1)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rgb1) l_rgb1))))

    
(unless (fboundp 'jm_getRgb2_0) (cl-defgeneric jm_getRgb2_0 (this)))
(cl-defmethod jm_getRgb2_0 ((this ColorDelta))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rgb2)))))

    
(unless (fboundp 'jm_setRgb2_1) (cl-defgeneric jm_setRgb2_1 (this p1)))
(cl-defmethod jm_setRgb2_1 ((this ColorDelta) l_rgb2)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rgb2) l_rgb2))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this ColorDelta))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "ColorDelta: ") (jm_toString_1 (StringUtil.jm_getInstance_0) (jm_getKey_0 this))) " RGB1: ") (jm_getRgb1_0 this)) " RGB2: ") (jm_getRgb2_0 this)))))))
(JR.inheritStatics "ColorDelta" "CacheableInterface")


(JR.classPackage "ColorDelta" "org.allbinary.media.image.comparison.color")

