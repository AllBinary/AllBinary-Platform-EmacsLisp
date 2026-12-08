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
;;;; package org.allbinary.logic.communication.smtp

(defclass EmailData (JObject)
  ())

(defvar EmailData.jcell_SERVER :jnone)
(defun EmailData.jstatic_SERVER ()
  (when (eq EmailData.jcell_SERVER :jnone) (setq EmailData.jcell_SERVER nil) (setq EmailData.jcell_SERVER "EMAIL_SERVER"))
  EmailData.jcell_SERVER)
(defun EmailData.jset_SERVER (value) (setq EmailData.jcell_SERVER value))
(gv-define-simple-setter EmailData.jstatic_SERVER EmailData.jset_SERVER)

(defvar EmailData.jcell_NAME :jnone)
(defun EmailData.jstatic_NAME ()
  (when (eq EmailData.jcell_NAME :jnone) (setq EmailData.jcell_NAME nil) (setq EmailData.jcell_NAME "EMAIL_NAME"))
  EmailData.jcell_NAME)
(defun EmailData.jset_NAME (value) (setq EmailData.jcell_NAME value))
(gv-define-simple-setter EmailData.jstatic_NAME EmailData.jset_NAME)

(defvar EmailData.jcell_FROM :jnone)
(defun EmailData.jstatic_FROM ()
  (when (eq EmailData.jcell_FROM :jnone) (setq EmailData.jcell_FROM nil) (setq EmailData.jcell_FROM "EMAIL_FROM"))
  EmailData.jcell_FROM)
(defun EmailData.jset_FROM (value) (setq EmailData.jcell_FROM value))
(gv-define-simple-setter EmailData.jstatic_FROM EmailData.jset_FROM)

(defvar EmailData.jcell_TO :jnone)
(defun EmailData.jstatic_TO ()
  (when (eq EmailData.jcell_TO :jnone) (setq EmailData.jcell_TO nil) (setq EmailData.jcell_TO "EMAIL_TO"))
  EmailData.jcell_TO)
(defun EmailData.jset_TO (value) (setq EmailData.jcell_TO value))
(gv-define-simple-setter EmailData.jstatic_TO EmailData.jset_TO)

(defvar EmailData.jcell_CC :jnone)
(defun EmailData.jstatic_CC ()
  (when (eq EmailData.jcell_CC :jnone) (setq EmailData.jcell_CC nil) (setq EmailData.jcell_CC "EMAIL_CC"))
  EmailData.jcell_CC)
(defun EmailData.jset_CC (value) (setq EmailData.jcell_CC value))
(gv-define-simple-setter EmailData.jstatic_CC EmailData.jset_CC)

(defvar EmailData.jcell_BCC :jnone)
(defun EmailData.jstatic_BCC ()
  (when (eq EmailData.jcell_BCC :jnone) (setq EmailData.jcell_BCC nil) (setq EmailData.jcell_BCC "EMAIL_BCC"))
  EmailData.jcell_BCC)
(defun EmailData.jset_BCC (value) (setq EmailData.jcell_BCC value))
(gv-define-simple-setter EmailData.jstatic_BCC EmailData.jset_BCC)

(defvar EmailData.jcell_SUBJECT :jnone)
(defun EmailData.jstatic_SUBJECT ()
  (when (eq EmailData.jcell_SUBJECT :jnone) (setq EmailData.jcell_SUBJECT nil) (setq EmailData.jcell_SUBJECT "EMAIL_SUBJECT"))
  EmailData.jcell_SUBJECT)
(defun EmailData.jset_SUBJECT (value) (setq EmailData.jcell_SUBJECT value))
(gv-define-simple-setter EmailData.jstatic_SUBJECT EmailData.jset_SUBJECT)

(defvar EmailData.jcell_CONTENT :jnone)
(defun EmailData.jstatic_CONTENT ()
  (when (eq EmailData.jcell_CONTENT :jnone) (setq EmailData.jcell_CONTENT nil) (setq EmailData.jcell_CONTENT "EMAIL_CONTENT"))
  EmailData.jcell_CONTENT)
(defun EmailData.jset_CONTENT (value) (setq EmailData.jcell_CONTENT value))
(gv-define-simple-setter EmailData.jstatic_CONTENT EmailData.jset_CONTENT)

    
(defun EmailData.jnew_0 ()
  (let ((this (make-instance 'EmailData)))
    (EmailData.jinit_0 this)
    this))

(defun EmailData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "EmailData" "org.allbinary.logic.communication.smtp")

