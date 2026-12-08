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
;;;; package org.allbinary.graphics.opengles.shader

(defclass ModelViewProjection (JObject)
  ())

(defvar ModelViewProjection.jcell_instance :jnone)
(defun ModelViewProjection.jstatic_instance ()
  (when (eq ModelViewProjection.jcell_instance :jnone) (setq ModelViewProjection.jcell_instance nil) (setq ModelViewProjection.jcell_instance (ModelViewProjection.jnew_0)))
  ModelViewProjection.jcell_instance)
(defun ModelViewProjection.jset_instance (value) (setq ModelViewProjection.jcell_instance value))
(gv-define-simple-setter ModelViewProjection.jstatic_instance ModelViewProjection.jset_instance)

(defun ModelViewProjection.jnew_0 ()
  (let ((this (make-instance 'ModelViewProjection)))
    (ModelViewProjection.jinit_0 this)
    this))

(defun ModelViewProjection.jinit_0 (this)
  this)

    
(defun ModelViewProjection.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ModelViewProjection.jstatic_instance)))))

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this ModelViewProjection))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_FLOAT_ARRAY)))))


(JR.classPackage "ModelViewProjection" "org.allbinary.graphics.opengles.shader")

