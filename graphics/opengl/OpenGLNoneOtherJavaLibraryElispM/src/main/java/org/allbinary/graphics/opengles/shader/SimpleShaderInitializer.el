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

(defclass SimpleShaderInitializer (ShaderInitializer)
  ())

(defvar SimpleShaderInitializer.jcell_instanceC :jnone)
(defun SimpleShaderInitializer.jstatic_instanceC ()
  (when (eq SimpleShaderInitializer.jcell_instanceC :jnone) (setq SimpleShaderInitializer.jcell_instanceC nil) (setq SimpleShaderInitializer.jcell_instanceC (SimpleShaderInitializer.jnew_0)))
  SimpleShaderInitializer.jcell_instanceC)
(defun SimpleShaderInitializer.jset_instanceC (value) (setq SimpleShaderInitializer.jcell_instanceC value))
(gv-define-simple-setter SimpleShaderInitializer.jstatic_instanceC SimpleShaderInitializer.jset_instanceC)

(defun SimpleShaderInitializer.jnew_0 ()
  (let ((this (make-instance 'SimpleShaderInitializer)))
    (SimpleShaderInitializer.jinit_0 this)
    this))

(defun SimpleShaderInitializer.jinit_0 (this)
  (JR.superInit "ShaderInitializer" 0 this)
  this)

    
(defun SimpleShaderInitializer.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SimpleShaderInitializer.jstatic_instanceC)))))
(JR.inheritStatics "SimpleShaderInitializer" "ShaderInitializer")


(JR.classPackage "SimpleShaderInitializer" "org.allbinary.graphics.opengles.shader")

