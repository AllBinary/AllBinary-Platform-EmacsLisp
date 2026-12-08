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

(defclass BasicColor (JObject)
  ((f_name :initform nil)
   (f_value :initform 0)
   (f_redComponent :initform 0.0)
   (f_greenComponent :initform 0.0)
   (f_blueComponent :initform 0.0)
   (f_alphaComponent :initform 0.0)
   (f_red :initform 0)
   (f_green :initform 0)
   (f_blue :initform 0)
   (f_alpha :initform 0)))

    
(defun BasicColor.jnew_3 (l_alphaValue l_value l_name)
  (let ((this (make-instance 'BasicColor)))
    (BasicColor.jinit_3 this l_alphaValue l_value l_name)
    this))

(defun BasicColor.jinit_3 (this l_alphaValue l_value l_name)
    
    
    
    
    
    
    
    
    
    
  (let (l_tempValue l_basicColorUtil l_alphaInt l_redInt l_greenInt l_blueInt)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf l_tempValue 0)
        (setf l_basicColorUtil (BasicColorUtil.jm_getInstance_0))
        (if (slot-value l_basicColorUtil 'f_isAlpha)
            (progn
            (if (slot-value l_basicColorUtil 'f_ffOpaque)
                (progn
                (setf l_tempValue (logior l_alphaValue l_value)))
                (progn
                (setf l_tempValue (logior (JR.i32 #x00000000) l_value)))))
            (progn
            (setf l_tempValue l_value)))
        (setf l_alphaInt (logand (ash l_tempValue (- (logand 24 31))) 255))
        (setf (JR.lexicalField this 'f_alpha) (JR.i16 l_alphaInt))
        (setf (JR.lexicalField this 'f_alphaComponent) (/ (float l_alphaInt) 255.0))
        (setf l_redInt (logand (ash l_tempValue (- (logand 16 31))) 255))
        (setf (JR.lexicalField this 'f_red) (JR.i16 l_redInt))
        (setf (JR.lexicalField this 'f_redComponent) (/ (float l_redInt) 255.0))
        (setf l_greenInt (logand (ash l_tempValue (- (logand 8 31))) 255))
        (setf (JR.lexicalField this 'f_green) (JR.i16 l_greenInt))
        (setf (JR.lexicalField this 'f_greenComponent) (/ (float l_greenInt) 255.0))
        (setf l_blueInt (logand l_tempValue 255))
        (setf (JR.lexicalField this 'f_blue) (JR.i16 l_blueInt))
        (setf (JR.lexicalField this 'f_blueComponent) (/ (float l_blueInt) 255.0))
        (setf (JR.lexicalField this 'f_value) l_tempValue)))
  this)

    
(unless (fboundp 'jm_intValue_0) (cl-defgeneric jm_intValue_0 (this)))
(cl-defmethod jm_intValue_0 ((this BasicColor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_value)))))

    
(unless (fboundp 'jm_toInt_0) (cl-defgeneric jm_toInt_0 (this)))
(cl-defmethod jm_toInt_0 ((this BasicColor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_value)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BasicColor))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "BasicColor: ")
        (jm_append_1 l_stringBuffer "Alpha: ")
        (jm_appendshort_1 l_stringBuffer (JR.lexicalField this 'f_alpha))
        (jm_append_1 l_stringBuffer " Red: ")
        (jm_appendshort_1 l_stringBuffer (JR.lexicalField this 'f_red))
        (jm_append_1 l_stringBuffer " Green: ")
        (jm_appendshort_1 l_stringBuffer (JR.lexicalField this 'f_green))
        (jm_append_1 l_stringBuffer " Blue: ")
        (jm_appendshort_1 l_stringBuffer (JR.lexicalField this 'f_blue))
        (jm_append_1 l_stringBuffer " Value: ")
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_value))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this BasicColor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getRedComponent_0) (cl-defgeneric jm_getRedComponent_0 (this)))
(cl-defmethod jm_getRedComponent_0 ((this BasicColor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_redComponent)))))

    
(unless (fboundp 'jm_getGreenComponent_0) (cl-defgeneric jm_getGreenComponent_0 (this)))
(cl-defmethod jm_getGreenComponent_0 ((this BasicColor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_greenComponent)))))

    
(unless (fboundp 'jm_getBlueComponent_0) (cl-defgeneric jm_getBlueComponent_0 (this)))
(cl-defmethod jm_getBlueComponent_0 ((this BasicColor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_blueComponent)))))

    
(unless (fboundp 'jm_getAlphaComponent_0) (cl-defgeneric jm_getAlphaComponent_0 (this)))
(cl-defmethod jm_getAlphaComponent_0 ((this BasicColor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_alphaComponent)))))


(JR.classPackage "BasicColor" "org.allbinary.graphics.color")

