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
;;;; package org.allbinary.image.opengles

(defclass OpenGLImageSpecificFactory (JObject)
  ((f_updating :initform nil)))

(defvar OpenGLImageSpecificFactory.jcell_instance :jnone)
(defun OpenGLImageSpecificFactory.jstatic_instance ()
  (when (eq OpenGLImageSpecificFactory.jcell_instance :jnone) (setq OpenGLImageSpecificFactory.jcell_instance nil) (setq OpenGLImageSpecificFactory.jcell_instance (OpenGLImageSpecificFactory.jnew_0)))
  OpenGLImageSpecificFactory.jcell_instance)
(defun OpenGLImageSpecificFactory.jset_instance (value) (setq OpenGLImageSpecificFactory.jcell_instance value))
(gv-define-simple-setter OpenGLImageSpecificFactory.jstatic_instance OpenGLImageSpecificFactory.jset_instance)

(defun OpenGLImageSpecificFactory.jnew_0 ()
  (let ((this (make-instance 'OpenGLImageSpecificFactory)))
    (OpenGLImageSpecificFactory.jinit_0 this)
    this))

(defun OpenGLImageSpecificFactory.jinit_0 (this)
    (setf (slot-value this 'f_updating) nil)
  this)

    
(defun OpenGLImageSpecificFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLImageSpecificFactory.jstatic_instance)))))


(JR.classPackage "OpenGLImageSpecificFactory" "org.allbinary.image.opengles")

