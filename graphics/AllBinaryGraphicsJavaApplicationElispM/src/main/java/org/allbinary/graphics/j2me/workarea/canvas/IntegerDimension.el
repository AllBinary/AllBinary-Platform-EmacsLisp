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
;;;; package org.allbinary.graphics.j2me.workarea.canvas

(defclass IntegerDimension (JObject)
  ((f_width :initform 0)
   (f_height :initform 0)))

    
(defun IntegerDimension.jnew_2 (l_width l_height)
  (let ((this (make-instance 'IntegerDimension)))
    (IntegerDimension.jinit_2 this l_width l_height)
    this))

(defun IntegerDimension.jinit_2 (this l_width l_height)
    
    
  (let ()
    (cl-block jreturn
        (jm_setWidth_1 this l_width)
        (jm_setHeight_1 this l_height)))
  this)

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this IntegerDimension))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_width)))))

    
(unless (fboundp 'jm_setWidth_1) (cl-defgeneric jm_setWidth_1 (this p1)))
(cl-defmethod jm_setWidth_1 ((this IntegerDimension) l_width)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_width) l_width))))

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this IntegerDimension))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_height)))))

    
(unless (fboundp 'jm_setHeight_1) (cl-defgeneric jm_setHeight_1 (this p1)))
(cl-defmethod jm_setHeight_1 ((this IntegerDimension) l_height)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_height) l_height))))


(JR.classPackage "IntegerDimension" "org.allbinary.graphics.j2me.workarea.canvas")

