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

(defclass ShaderInitializer (JObject)
  ((f_commonStrings :initform nil)))

(defvar ShaderInitializer.jcell_instance :jnone)
(defun ShaderInitializer.jstatic_instance ()
  (when (eq ShaderInitializer.jcell_instance :jnone) (setq ShaderInitializer.jcell_instance nil) (setq ShaderInitializer.jcell_instance (ShaderInitializer.jnew_0)))
  ShaderInitializer.jcell_instance)
(defun ShaderInitializer.jset_instance (value) (setq ShaderInitializer.jcell_instance value))
(gv-define-simple-setter ShaderInitializer.jstatic_instance ShaderInitializer.jset_instance)

(defun ShaderInitializer.jnew_0 ()
  (let ((this (make-instance 'ShaderInitializer)))
    (ShaderInitializer.jinit_0 this)
    this))

(defun ShaderInitializer.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)

    
(defun ShaderInitializer.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ShaderInitializer.jstatic_instance)))))

    
(unless (fboundp 'jm_init_3) (cl-defgeneric jm_init_3 (this p1 p2 p3)))
(cl-defmethod jm_init_3 ((this ShaderInitializer) l_gl l_shader l_attributeArray)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))


(JR.classPackage "ShaderInitializer" "org.allbinary.graphics.opengles.shader")

