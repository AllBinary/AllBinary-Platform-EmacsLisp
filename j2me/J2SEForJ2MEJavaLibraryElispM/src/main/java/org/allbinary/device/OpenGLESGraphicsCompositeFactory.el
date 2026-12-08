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
;;;; package org.allbinary.device

(defclass OpenGLESGraphicsCompositeFactory (JObject)
  ((f_openGLESGraphicsFactory :initform nil)))

(defvar OpenGLESGraphicsCompositeFactory.jcell_instance :jnone)
(defun OpenGLESGraphicsCompositeFactory.jstatic_instance ()
  (when (eq OpenGLESGraphicsCompositeFactory.jcell_instance :jnone) (setq OpenGLESGraphicsCompositeFactory.jcell_instance nil) (setq OpenGLESGraphicsCompositeFactory.jcell_instance (OpenGLESGraphicsCompositeFactory.jnew_0)))
  OpenGLESGraphicsCompositeFactory.jcell_instance)
(defun OpenGLESGraphicsCompositeFactory.jset_instance (value) (setq OpenGLESGraphicsCompositeFactory.jcell_instance value))
(gv-define-simple-setter OpenGLESGraphicsCompositeFactory.jstatic_instance OpenGLESGraphicsCompositeFactory.jset_instance)

(defun OpenGLESGraphicsCompositeFactory.jnew_0 ()
  (let ((this (make-instance 'OpenGLESGraphicsCompositeFactory)))
    (OpenGLESGraphicsCompositeFactory.jinit_0 this)
    this))

(defun OpenGLESGraphicsCompositeFactory.jinit_0 (this)
    (setf (slot-value this 'f_openGLESGraphicsFactory) (OpenGLESGraphicsFactory.jnew_0))
  this)

    
(defun OpenGLESGraphicsCompositeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLESGraphicsCompositeFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this OpenGLESGraphicsCompositeFactory) l_openGLESGraphicsFactory)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_openGLESGraphicsFactory) l_openGLESGraphicsFactory))))

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this OpenGLESGraphicsCompositeFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_openGLESGraphicsFactory)))))


(JR.classPackage "OpenGLESGraphicsCompositeFactory" "org.allbinary.device")

