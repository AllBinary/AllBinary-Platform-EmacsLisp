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
;;;; package org.allbinary.logic.communication.ftp.configuration

(defclass FtpConfigurationData (JObject)
  ())

(defvar FtpConfigurationData.jcell_NAME :jnone)
(defun FtpConfigurationData.jstatic_NAME ()
  (when (eq FtpConfigurationData.jcell_NAME :jnone) (setq FtpConfigurationData.jcell_NAME nil) (setq FtpConfigurationData.jcell_NAME "FTP_NAME"))
  FtpConfigurationData.jcell_NAME)
(defun FtpConfigurationData.jset_NAME (value) (setq FtpConfigurationData.jcell_NAME value))
(gv-define-simple-setter FtpConfigurationData.jstatic_NAME FtpConfigurationData.jset_NAME)

(defvar FtpConfigurationData.jcell_SERVER :jnone)
(defun FtpConfigurationData.jstatic_SERVER ()
  (when (eq FtpConfigurationData.jcell_SERVER :jnone) (setq FtpConfigurationData.jcell_SERVER nil) (setq FtpConfigurationData.jcell_SERVER "FTP_SERVER"))
  FtpConfigurationData.jcell_SERVER)
(defun FtpConfigurationData.jset_SERVER (value) (setq FtpConfigurationData.jcell_SERVER value))
(gv-define-simple-setter FtpConfigurationData.jstatic_SERVER FtpConfigurationData.jset_SERVER)

(defvar FtpConfigurationData.jcell_PATH :jnone)
(defun FtpConfigurationData.jstatic_PATH ()
  (when (eq FtpConfigurationData.jcell_PATH :jnone) (setq FtpConfigurationData.jcell_PATH nil) (setq FtpConfigurationData.jcell_PATH "FTP_PATH"))
  FtpConfigurationData.jcell_PATH)
(defun FtpConfigurationData.jset_PATH (value) (setq FtpConfigurationData.jcell_PATH value))
(gv-define-simple-setter FtpConfigurationData.jstatic_PATH FtpConfigurationData.jset_PATH)

(defvar FtpConfigurationData.jcell_USERNAME :jnone)
(defun FtpConfigurationData.jstatic_USERNAME ()
  (when (eq FtpConfigurationData.jcell_USERNAME :jnone) (setq FtpConfigurationData.jcell_USERNAME nil) (setq FtpConfigurationData.jcell_USERNAME "FTP_USERNAME"))
  FtpConfigurationData.jcell_USERNAME)
(defun FtpConfigurationData.jset_USERNAME (value) (setq FtpConfigurationData.jcell_USERNAME value))
(gv-define-simple-setter FtpConfigurationData.jstatic_USERNAME FtpConfigurationData.jset_USERNAME)

(defvar FtpConfigurationData.jcell_PASSWORD :jnone)
(defun FtpConfigurationData.jstatic_PASSWORD ()
  (when (eq FtpConfigurationData.jcell_PASSWORD :jnone) (setq FtpConfigurationData.jcell_PASSWORD nil) (setq FtpConfigurationData.jcell_PASSWORD "FTP_PASSWORD"))
  FtpConfigurationData.jcell_PASSWORD)
(defun FtpConfigurationData.jset_PASSWORD (value) (setq FtpConfigurationData.jcell_PASSWORD value))
(gv-define-simple-setter FtpConfigurationData.jstatic_PASSWORD FtpConfigurationData.jset_PASSWORD)

    
(defun FtpConfigurationData.jnew_0 ()
  (let ((this (make-instance 'FtpConfigurationData)))
    (FtpConfigurationData.jinit_0 this)
    this))

(defun FtpConfigurationData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "FtpConfigurationData" "org.allbinary.logic.communication.ftp.configuration")

