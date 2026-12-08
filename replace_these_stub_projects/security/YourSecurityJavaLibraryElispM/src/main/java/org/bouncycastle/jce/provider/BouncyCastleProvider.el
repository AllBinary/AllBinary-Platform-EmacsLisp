;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.bouncycastle.jce.provider

(defclass BouncyCastleProvider (Provider)
  ())

(defvar BouncyCastleProvider.jcell_info :jnone)
(defun BouncyCastleProvider.jstatic_info ()
  (when (eq BouncyCastleProvider.jcell_info :jnone) (setq BouncyCastleProvider.jcell_info nil) (setq BouncyCastleProvider.jcell_info "BouncyCastle Security Provider v1.41"))
  BouncyCastleProvider.jcell_info)
(defun BouncyCastleProvider.jset_info (value) (setq BouncyCastleProvider.jcell_info value))
(gv-define-simple-setter BouncyCastleProvider.jstatic_info BouncyCastleProvider.jset_info)

(defvar BouncyCastleProvider.jcell_PROVIDER_NAME :jnone)
(defun BouncyCastleProvider.jstatic_PROVIDER_NAME ()
  (when (eq BouncyCastleProvider.jcell_PROVIDER_NAME :jnone) (setq BouncyCastleProvider.jcell_PROVIDER_NAME nil) (setq BouncyCastleProvider.jcell_PROVIDER_NAME "BC"))
  BouncyCastleProvider.jcell_PROVIDER_NAME)
(defun BouncyCastleProvider.jset_PROVIDER_NAME (value) (setq BouncyCastleProvider.jcell_PROVIDER_NAME value))
(gv-define-simple-setter BouncyCastleProvider.jstatic_PROVIDER_NAME BouncyCastleProvider.jset_PROVIDER_NAME)

    
(defun BouncyCastleProvider.jnew_0 ()
  (let ((this (make-instance 'BouncyCastleProvider)))
    (BouncyCastleProvider.jinit_0 this)
    this))

(defun BouncyCastleProvider.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Provider" 3 this (BouncyCastleProvider.jstatic_PROVIDER_NAME) 1.41 (BouncyCastleProvider.jstatic_info)) nil)))
  this)

    
(unless (fboundp 'jm_setParameter_2) (cl-defgeneric jm_setParameter_2 (this p1 p2)))
(cl-defmethod jm_setParameter_2 ((this BouncyCastleProvider) l_parameterName l_parameter)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "BouncyCastleProvider" "Provider")


(JR.classPackage "BouncyCastleProvider" "org.bouncycastle.jce.provider")

