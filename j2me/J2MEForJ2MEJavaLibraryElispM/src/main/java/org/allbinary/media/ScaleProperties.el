;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.media

(defclass ScaleProperties (JObject)
  ((f_scaleX :initform 0.0)
   (f_scaleY :initform 0.0)
   (f_scaleWidth :initform 0)
   (f_scaleHeight :initform 0)
   (f_shouldScale :initform nil)))

(defvar ScaleProperties.jcell_instance :jnone)
(defun ScaleProperties.jstatic_instance ()
  (when (eq ScaleProperties.jcell_instance :jnone) (setq ScaleProperties.jcell_instance nil) (setq ScaleProperties.jcell_instance (ScaleProperties.jnew_0)))
  ScaleProperties.jcell_instance)
(defun ScaleProperties.jset_instance (value) (setq ScaleProperties.jcell_instance value))
(gv-define-simple-setter ScaleProperties.jstatic_instance ScaleProperties.jset_instance)

(defun ScaleProperties.jnew_0 ()
  (let ((this (make-instance 'ScaleProperties)))
    (ScaleProperties.jinit_0 this)
    this))

(defun ScaleProperties.jinit_0 (this)
    (setf (slot-value this 'f_scaleX) 1.0)
    (setf (slot-value this 'f_scaleY) 1.0)
    
    
    
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this ScaleProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendfloat_1 (jm_append_1 (jm_appendfloat_1 (jm_append_1 (jm_appendboolean_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_COLON_SEP)) (JR.lexicalField this 'f_shouldScale)) "scaleX: ") (JR.lexicalField this 'f_scaleX)) "scaleY: ") (JR.lexicalField this 'f_scaleY)) "scaleWidth: ") (JR.lexicalField this 'f_scaleWidth)) "scaleHeight: ") (JR.lexicalField this 'f_scaleHeight)))))))


(JR.classPackage "ScaleProperties" "org.allbinary.media")

