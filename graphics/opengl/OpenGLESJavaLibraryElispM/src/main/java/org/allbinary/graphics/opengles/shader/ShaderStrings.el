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

(defclass ShaderStrings (JObject)
  ((f_NO_PROGRAM_HANDLE :initform nil)
   (f_UNIFORM_BLOCK_HANDLE :initform nil)
   (f_UNIFORM_HANDLE :initform nil)
   (f_UNIFORM_ATTRIBUTE_HANDLE :initform nil)))

(defvar ShaderStrings.jcell_instance :jnone)
(defun ShaderStrings.jstatic_instance ()
  (when (eq ShaderStrings.jcell_instance :jnone) (setq ShaderStrings.jcell_instance nil) (setq ShaderStrings.jcell_instance (ShaderStrings.jnew_0)))
  ShaderStrings.jcell_instance)
(defun ShaderStrings.jset_instance (value) (setq ShaderStrings.jcell_instance value))
(gv-define-simple-setter ShaderStrings.jstatic_instance ShaderStrings.jset_instance)

(defun ShaderStrings.jnew_0 ()
  (let ((this (make-instance 'ShaderStrings)))
    (ShaderStrings.jinit_0 this)
    this))

(defun ShaderStrings.jinit_0 (this)
    (setf (slot-value this 'f_NO_PROGRAM_HANDLE) "No program handle")
    (setf (slot-value this 'f_UNIFORM_BLOCK_HANDLE) "Uniform Block Handle: ")
    (setf (slot-value this 'f_UNIFORM_HANDLE) "Uniform Handle: ")
    (setf (slot-value this 'f_UNIFORM_ATTRIBUTE_HANDLE) "Uniform Attribute Handle: ")
  this)

    
(defun ShaderStrings.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ShaderStrings.jstatic_instance)))))


(JR.classPackage "ShaderStrings" "org.allbinary.graphics.opengles.shader")

