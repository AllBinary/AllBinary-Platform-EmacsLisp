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
;;;; package org.allbinary.android

(defclass AndroidInfoFactory (JObject)
  ((f_version :initform 0)))

(defvar AndroidInfoFactory.jcell_instance :jnone)
(defun AndroidInfoFactory.jstatic_instance ()
  (when (eq AndroidInfoFactory.jcell_instance :jnone) (setq AndroidInfoFactory.jcell_instance nil) (setq AndroidInfoFactory.jcell_instance (AndroidInfoFactory.jnew_0)))
  AndroidInfoFactory.jcell_instance)
(defun AndroidInfoFactory.jset_instance (value) (setq AndroidInfoFactory.jcell_instance value))
(gv-define-simple-setter AndroidInfoFactory.jstatic_instance AndroidInfoFactory.jset_instance)

(defun AndroidInfoFactory.jnew_0 ()
  (let ((this (make-instance 'AndroidInfoFactory)))
    (AndroidInfoFactory.jinit_0 this)
    this))

(defun AndroidInfoFactory.jinit_0 (this)
    (setf (slot-value this 'f_version) (Integer.jm_parseInt_1 (slot-value (Build.jstatic_VERSION) 'f_SDK)))
  this)

    
(defun AndroidInfoFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AndroidInfoFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getVersion_0) (cl-defgeneric jm_getVersion_0 (this)))
(cl-defmethod jm_getVersion_0 ((this AndroidInfoFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_version)))))


(JR.classPackage "AndroidInfoFactory" "org.allbinary.android")

