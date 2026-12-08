;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.control.crypt

(defclass SuperCrypt (JObject)
  ())

(defvar SuperCrypt.jcell_KEYMAX :jnone)
(defun SuperCrypt.jstatic_KEYMAX ()
  (when (eq SuperCrypt.jcell_KEYMAX :jnone) (setq SuperCrypt.jcell_KEYMAX 0) (setq SuperCrypt.jcell_KEYMAX 0))
  SuperCrypt.jcell_KEYMAX)
(defun SuperCrypt.jset_KEYMAX (value) (setq SuperCrypt.jcell_KEYMAX value))
(gv-define-simple-setter SuperCrypt.jstatic_KEYMAX SuperCrypt.jset_KEYMAX)

    
(defun SuperCrypt.jnew_1 (l_key)
  (let ((this (make-instance 'SuperCrypt)))
    (SuperCrypt.jinit_1 this l_key)
    this))

(defun SuperCrypt.jinit_1 (this l_key)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_encrypt_1) (cl-defgeneric jm_encrypt_1 (this p1)))
(cl-defmethod jm_encrypt_1 ((this SuperCrypt) l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_decrypt_1) (cl-defgeneric jm_decrypt_1 (this p1)))
(cl-defmethod jm_decrypt_1 ((this SuperCrypt) l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))


(JR.classPackage "SuperCrypt" "org.allbinary.logic.control.crypt")

