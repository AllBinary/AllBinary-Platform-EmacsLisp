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

(defclass ShaderUpdater (JObject)
  ((f_commonStrings :initform nil)
   (f_rendererStrings :initform nil)))

(defvar ShaderUpdater.jcell_instance :jnone)
(defun ShaderUpdater.jstatic_instance ()
  (when (eq ShaderUpdater.jcell_instance :jnone) (setq ShaderUpdater.jcell_instance nil) (setq ShaderUpdater.jcell_instance (ShaderUpdater.jnew_0)))
  ShaderUpdater.jcell_instance)
(defun ShaderUpdater.jset_instance (value) (setq ShaderUpdater.jcell_instance value))
(gv-define-simple-setter ShaderUpdater.jstatic_instance ShaderUpdater.jset_instance)

(defun ShaderUpdater.jnew_0 ()
  (let ((this (make-instance 'ShaderUpdater)))
    (ShaderUpdater.jinit_0 this)
    this))

(defun ShaderUpdater.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_rendererStrings) (RendererStrings.jm_getInstance_0))
  this)

    
(defun ShaderUpdater.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ShaderUpdater.jstatic_instance)))))

    
(unless (fboundp 'jm_onSurfaceCreated_2) (cl-defgeneric jm_onSurfaceCreated_2 (this p1 p2)))
(cl-defmethod jm_onSurfaceCreated_2 ((this ShaderUpdater) l_gl l_eglConfig)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "ShaderUpdater" "org.allbinary.graphics.opengles.shader")

