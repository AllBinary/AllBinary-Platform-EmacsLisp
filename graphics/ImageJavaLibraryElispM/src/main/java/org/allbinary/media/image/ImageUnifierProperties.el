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
;;;; package org.allbinary.media.image

(defclass ImageUnifierProperties (JObject)
  ((f_rows :initform nil)
   (f_columns :initform nil)
   (f_imageUnifierCell :initform nil)))

    
(defun ImageUnifierProperties.jnew_0 ()
  (let ((this (make-instance 'ImageUnifierProperties)))
    (ImageUnifierProperties.jinit_0 this)
    this))

(defun ImageUnifierProperties.jinit_0 (this)
    
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this ImageUnifierProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (* (jm_intValue_0 (jm_getColumns_0 this)) (jm_intValue_0 (jm_getWidth_0 (jm_getImageUnifierCell_0 this)))))))))

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this ImageUnifierProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (* (jm_intValue_0 (jm_getRows_0 this)) (jm_intValue_0 (jm_getHeight_0 (jm_getImageUnifierCell_0 this)))))))))

    
(unless (fboundp 'jm_getRows_0) (cl-defgeneric jm_getRows_0 (this)))
(cl-defmethod jm_getRows_0 ((this ImageUnifierProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rows)))))

    
(unless (fboundp 'jm_setRows_1) (cl-defgeneric jm_setRows_1 (this p1)))
(cl-defmethod jm_setRows_1 ((this ImageUnifierProperties) l_rows)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rows) l_rows))))

    
(unless (fboundp 'jm_getColumns_0) (cl-defgeneric jm_getColumns_0 (this)))
(cl-defmethod jm_getColumns_0 ((this ImageUnifierProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_columns)))))

    
(unless (fboundp 'jm_setColumns_1) (cl-defgeneric jm_setColumns_1 (this p1)))
(cl-defmethod jm_setColumns_1 ((this ImageUnifierProperties) l_columns)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_columns) l_columns))))

    
(unless (fboundp 'jm_getImageUnifierCell_0) (cl-defgeneric jm_getImageUnifierCell_0 (this)))
(cl-defmethod jm_getImageUnifierCell_0 ((this ImageUnifierProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageUnifierCell)))))

    
(unless (fboundp 'jm_setImageUnifierCell_1) (cl-defgeneric jm_setImageUnifierCell_1 (this p1)))
(cl-defmethod jm_setImageUnifierCell_1 ((this ImageUnifierProperties) l_imageUnifierCell)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageUnifierCell) l_imageUnifierCell))))


(JR.classPackage "ImageUnifierProperties" "org.allbinary.media.image")

