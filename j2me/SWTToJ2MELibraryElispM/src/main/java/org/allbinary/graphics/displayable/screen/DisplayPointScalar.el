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
;;;; package org.allbinary.graphics.displayable.screen

(defclass DisplayPointScalar (JObject)
  ())

(defvar DisplayPointScalar.jcell_instance :jnone)
(defun DisplayPointScalar.jstatic_instance ()
  (when (eq DisplayPointScalar.jcell_instance :jnone) (setq DisplayPointScalar.jcell_instance nil) (setq DisplayPointScalar.jcell_instance (DisplayPointScalar.jnew_0)))
  DisplayPointScalar.jcell_instance)
(defun DisplayPointScalar.jset_instance (value) (setq DisplayPointScalar.jcell_instance value))
(gv-define-simple-setter DisplayPointScalar.jstatic_instance DisplayPointScalar.jset_instance)

    
(defun DisplayPointScalar.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DisplayPointScalar.jstatic_instance)))))

    
(defun DisplayPointScalar.jnew_0 ()
  (let ((this (make-instance 'DisplayPointScalar)))
    (DisplayPointScalar.jinit_0 this)
    this))

(defun DisplayPointScalar.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_processX_1) (cl-defgeneric jm_processX_1 (this p1)))
(cl-defmethod jm_processX_1 ((this DisplayPointScalar) l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn l_value))))

    
(unless (fboundp 'jm_processY_1) (cl-defgeneric jm_processY_1 (this p1)))
(cl-defmethod jm_processY_1 ((this DisplayPointScalar) l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn l_value))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this DisplayPointScalar) l_point)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn l_point))))


(JR.classPackage "DisplayPointScalar" "org.allbinary.graphics.displayable.screen")

