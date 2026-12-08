;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2026 AllBinary 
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
;;;; package org.allbinary.logic

(defclass VectorUtil (JObject)
  ())

(defvar VectorUtil.jcell_instance :jnone)
(defun VectorUtil.jstatic_instance ()
  (when (eq VectorUtil.jcell_instance :jnone) (setq VectorUtil.jcell_instance nil) (setq VectorUtil.jcell_instance (VectorUtil.jnew_0)))
  VectorUtil.jcell_instance)
(defun VectorUtil.jset_instance (value) (setq VectorUtil.jcell_instance value))
(gv-define-simple-setter VectorUtil.jstatic_instance VectorUtil.jset_instance)

(defun VectorUtil.jnew_0 ()
  (let ((this (make-instance 'VectorUtil)))
    (VectorUtil.jinit_0 this)
    this))

(defun VectorUtil.jinit_0 (this)
  this)

    
(defun VectorUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (VectorUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getSize_1) (cl-defgeneric jm_getSize_1 (this p1)))
(cl-defmethod jm_getSize_1 ((this VectorUtil) l_anyType)
  (let (l_vector)
    (cl-block jreturn
        (setf l_vector l_anyType)
        (cl-return-from jreturn (jm_size_0 l_vector)))))

    
(unless (fboundp 'jm_elementAt_2) (cl-defgeneric jm_elementAt_2 (this p1 p2)))
(cl-defmethod jm_elementAt_2 ((this VectorUtil) l_anyType l_index)
  (let (l_vector)
    (cl-block jreturn
        (setf l_vector l_anyType)
        (cl-return-from jreturn (jm_elementAt_1 l_vector l_index)))))


(JR.classPackage "VectorUtil" "org.allbinary.logic")

