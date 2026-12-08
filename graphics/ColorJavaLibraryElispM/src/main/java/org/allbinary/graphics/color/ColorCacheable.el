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
;;;; package org.allbinary.graphics.color

(defclass ColorCacheable (JObject)
  ((f_key :initform nil)
   (f_color :initform nil)))

(JR.registerInterfaces (quote ColorCacheable) (quote (CacheableInterface )))

    
(defun ColorCacheable.jnew_1 (l_key)
  (let ((this (make-instance 'ColorCacheable)))
    (ColorCacheable.jinit_1 this l_key)
    this))

(defun ColorCacheable.jinit_1 (this l_key)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_key) l_key)
        (setf (JR.lexicalField this 'f_color) (Color.jnew_1 (jm_intValue_0 l_key)))))
  this)

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this ColorCacheable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_key)))))

    
(unless (fboundp 'jm_getColor_0) (cl-defgeneric jm_getColor_0 (this)))
(cl-defmethod jm_getColor_0 ((this ColorCacheable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_color)))))

    
(unless (fboundp 'jm_setColor_1) (cl-defgeneric jm_setColor_1 (this p1)))
(cl-defmethod jm_setColor_1 ((this ColorCacheable) l_color)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_color) l_color))))
(JR.inheritStatics "ColorCacheable" "CacheableInterface")


(JR.classPackage "ColorCacheable" "org.allbinary.graphics.color")

