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
;;;; package org.allbinary.media.image.comparison.pixel

(defclass PixelDelta (JObject)
  ((f_point :initform nil)
   (f_colorDelta :initform nil)
   (f_key :initform nil)))

(JR.registerInterfaces (quote PixelDelta) (quote (CacheableInterface )))

    
(defun PixelDelta.jnew_2 (l_point l_colorDelta)
  (let ((this (make-instance 'PixelDelta)))
    (PixelDelta.jinit_2 this l_point l_colorDelta)
    this))

(defun PixelDelta.jinit_2 (this l_point l_colorDelta)
    
    
    
  (let ()
    (cl-block jreturn
        (jm_setPoint_1 this l_point)
        (jm_setColorDelta_1 this l_colorDelta)
        (setf (JR.lexicalField this 'f_key) (PixelDelta.jm_getKey_2 (jm_getPoint_0 this) (jm_getColorDelta_0 this)))))
  this)

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this PixelDelta))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_key)))))

    
(defun PixelDelta.jm_getKey_2 (l_point l_colorDelta)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_append_1 (jm_append_1 (jm_appendint_1 (StringMaker.jnew_0) (jm_hashCode_1 (TsUtil.jm_getInstance_0) l_point)) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) (JR.toString (jm_getKey_0 l_colorDelta))))))))

    
(unless (fboundp 'jm_getPoint_0) (cl-defgeneric jm_getPoint_0 (this)))
(cl-defmethod jm_getPoint_0 ((this PixelDelta))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_point)))))

    
(unless (fboundp 'jm_setPoint_1) (cl-defgeneric jm_setPoint_1 (this p1)))
(cl-defmethod jm_setPoint_1 ((this PixelDelta) l_point)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_point) l_point))))

    
(unless (fboundp 'jm_getColorDelta_0) (cl-defgeneric jm_getColorDelta_0 (this)))
(cl-defmethod jm_getColorDelta_0 ((this PixelDelta))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_colorDelta)))))

    
(unless (fboundp 'jm_setColorDelta_1) (cl-defgeneric jm_setColorDelta_1 (this p1)))
(cl-defmethod jm_setColorDelta_1 ((this PixelDelta) l_colorDelta)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_colorDelta) l_colorDelta))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this PixelDelta))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "PixelDelta: Point: ") (jm_toString_0 (JR.lexicalField this 'f_point))) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) (jm_toString_0 (JR.lexicalField this 'f_colorDelta))))))))
(JR.inheritStatics "PixelDelta" "CacheableInterface")


(JR.classPackage "PixelDelta" "org.allbinary.media.image.comparison.pixel")

