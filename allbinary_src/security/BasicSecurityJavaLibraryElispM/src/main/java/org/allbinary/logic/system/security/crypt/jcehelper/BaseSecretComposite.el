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
;;;; package org.allbinary.logic.system.security.crypt.jcehelper

(defclass BaseSecretComposite (JObject)
  ())

(defvar BaseSecretComposite.jcell_NULL_SECRET_COMPOSITE :jnone)
(defun BaseSecretComposite.jstatic_NULL_SECRET_COMPOSITE ()
  (when (eq BaseSecretComposite.jcell_NULL_SECRET_COMPOSITE :jnone) (setq BaseSecretComposite.jcell_NULL_SECRET_COMPOSITE nil) (setq BaseSecretComposite.jcell_NULL_SECRET_COMPOSITE (BaseSecretComposite.jnew_0)))
  BaseSecretComposite.jcell_NULL_SECRET_COMPOSITE)
(defun BaseSecretComposite.jset_NULL_SECRET_COMPOSITE (value) (setq BaseSecretComposite.jcell_NULL_SECRET_COMPOSITE value))
(gv-define-simple-setter BaseSecretComposite.jstatic_NULL_SECRET_COMPOSITE BaseSecretComposite.jset_NULL_SECRET_COMPOSITE)

(defun BaseSecretComposite.jnew_0 ()
  (let ((this (make-instance 'BaseSecretComposite)))
    (BaseSecretComposite.jinit_0 this)
    this))

(defun BaseSecretComposite.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_encrypt_1) (cl-defgeneric jm_encrypt_1 (this p1)))
(cl-defmethod jm_encrypt_1 ((this BaseSecretComposite) l_array)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_BYTE_ARRAY)))))

    
(unless (fboundp 'jm_decrypt_1) (cl-defgeneric jm_decrypt_1 (this p1)))
(cl-defmethod jm_decrypt_1 ((this BaseSecretComposite) l_array)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_BYTE_ARRAY)))))


(JR.classPackage "BaseSecretComposite" "org.allbinary.logic.system.security.crypt.jcehelper")

