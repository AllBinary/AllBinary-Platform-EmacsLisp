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
;;;; package org.allbinary.graphics

(defclass Rectangle (JObject)
  ((f_point :initform nil)
   (f_width :initform 0)
   (f_height :initform 0)))

    
(defun Rectangle.jnew_3 (l_point l_width l_height)
  (let ((this (make-instance 'Rectangle)))
    (Rectangle.jinit_3 this l_point l_width l_height)
    this))

(defun Rectangle.jinit_3 (this l_point l_width l_height)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_point) l_point)
        (setf (JR.lexicalField this 'f_width) l_width)
        (setf (JR.lexicalField this 'f_height) l_height)))
  this)

    
(unless (fboundp 'jm_getPoint_0) (cl-defgeneric jm_getPoint_0 (this)))
(cl-defmethod jm_getPoint_0 ((this Rectangle))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_point)))))

    
(unless (fboundp 'jm_setPoint_1) (cl-defgeneric jm_setPoint_1 (this p1)))
(cl-defmethod jm_setPoint_1 ((this Rectangle) l_point)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_point) l_point))))

    
(unless (fboundp 'jm_getMaxX_0) (cl-defgeneric jm_getMaxX_0 (this)))
(cl-defmethod jm_getMaxX_0 ((this Rectangle))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (+ (jm_getX_0 (JR.lexicalField this 'f_point)) (JR.lexicalField this 'f_width)))))))

    
(unless (fboundp 'jm_getMaxY_0) (cl-defgeneric jm_getMaxY_0 (this)))
(cl-defmethod jm_getMaxY_0 ((this Rectangle))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (+ (jm_getY_0 (JR.lexicalField this 'f_point)) (JR.lexicalField this 'f_height)))))))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this Rectangle))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_width)))))

    
(unless (fboundp 'jm_setWidth_1) (cl-defgeneric jm_setWidth_1 (this p1)))
(cl-defmethod jm_setWidth_1 ((this Rectangle) l_width)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_width) l_width))))

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this Rectangle))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_height)))))

    
(unless (fboundp 'jm_setHeight_1) (cl-defgeneric jm_setHeight_1 (this p1)))
(cl-defmethod jm_setHeight_1 ((this Rectangle) l_height)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_height) l_height))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this Rectangle))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_toString_0 (jm_getPoint_0 this)))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_WIDTH_LABEL))
        (jm_appendint_1 l_stringBuffer (jm_getWidth_0 this))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_HEIGHT_LABEL))
        (jm_appendint_1 l_stringBuffer (jm_getHeight_0 this))
        (jm_append_1 l_stringBuffer " MaxX: ")
        (jm_appendint_1 l_stringBuffer (jm_getMaxX_0 this))
        (jm_append_1 l_stringBuffer " MaxY: ")
        (jm_appendint_1 l_stringBuffer (jm_getMaxY_0 this))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "Rectangle" "org.allbinary.graphics")

