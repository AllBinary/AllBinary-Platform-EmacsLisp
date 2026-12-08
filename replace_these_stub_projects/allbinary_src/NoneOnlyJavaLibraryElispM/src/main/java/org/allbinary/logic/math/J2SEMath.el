;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.logic.math

(defclass J2SEMath (JObject)
  ())

(defvar J2SEMath.jcell_instance :jnone)
(defun J2SEMath.jstatic_instance ()
  (when (eq J2SEMath.jcell_instance :jnone) (setq J2SEMath.jcell_instance nil) (setq J2SEMath.jcell_instance (J2SEMath.jnew_0)))
  J2SEMath.jcell_instance)
(defun J2SEMath.jset_instance (value) (setq J2SEMath.jcell_instance value))
(gv-define-simple-setter J2SEMath.jstatic_instance J2SEMath.jset_instance)

(defun J2SEMath.jnew_0 ()
  (let ((this (make-instance 'J2SEMath)))
    (J2SEMath.jinit_0 this)
    this))

(defun J2SEMath.jinit_0 (this)
  this)

    
(defun J2SEMath.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (J2SEMath.jstatic_instance)))))

    
(unless (fboundp 'jm_round_1) (cl-defgeneric jm_round_1 (this p1)))
(cl-defmethod jm_round_1 ((this J2SEMath) l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.math_round l_value)))))

    
(unless (fboundp 'jm_abs_1) (cl-defgeneric jm_abs_1 (this p1)))
(cl-defmethod jm_abs_1 ((this J2SEMath) l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (if (< l_value 0.0) (- l_value) l_value)))))

    
(unless (fboundp 'jm_absdouble_1) (cl-defgeneric jm_absdouble_1 (this p1)))
(cl-defmethod jm_absdouble_1 ((this J2SEMath) l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (if (< l_value 0.0) (- l_value) l_value)))))


(JR.classPackage "J2SEMath" "org.allbinary.logic.math")

