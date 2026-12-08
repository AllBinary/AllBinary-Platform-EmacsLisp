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
;;;; package org.allbinary.globals

(defclass UrlGlobalsData (JObject)
  ())

(defvar UrlGlobalsData.jcell_NAME :jnone)
(defun UrlGlobalsData.jstatic_NAME ()
  (when (eq UrlGlobalsData.jcell_NAME :jnone) (setq UrlGlobalsData.jcell_NAME nil) (setq UrlGlobalsData.jcell_NAME "URLGLOBALS_NAME"))
  UrlGlobalsData.jcell_NAME)
(defun UrlGlobalsData.jset_NAME (value) (setq UrlGlobalsData.jcell_NAME value))
(gv-define-simple-setter UrlGlobalsData.jstatic_NAME UrlGlobalsData.jset_NAME)

(defvar UrlGlobalsData.jcell_WEBAPPPATH :jnone)
(defun UrlGlobalsData.jstatic_WEBAPPPATH ()
  (when (eq UrlGlobalsData.jcell_WEBAPPPATH :jnone) (setq UrlGlobalsData.jcell_WEBAPPPATH nil) (setq UrlGlobalsData.jcell_WEBAPPPATH "URLGLOBALS_WEBAPPPATH"))
  UrlGlobalsData.jcell_WEBAPPPATH)
(defun UrlGlobalsData.jset_WEBAPPPATH (value) (setq UrlGlobalsData.jcell_WEBAPPPATH value))
(gv-define-simple-setter UrlGlobalsData.jstatic_WEBAPPPATH UrlGlobalsData.jset_WEBAPPPATH)

(defvar UrlGlobalsData.jcell_TESTINGMODE :jnone)
(defun UrlGlobalsData.jstatic_TESTINGMODE ()
  (when (eq UrlGlobalsData.jcell_TESTINGMODE :jnone) (setq UrlGlobalsData.jcell_TESTINGMODE nil) (setq UrlGlobalsData.jcell_TESTINGMODE "URLGLOBALS_TESTINGMODE"))
  UrlGlobalsData.jcell_TESTINGMODE)
(defun UrlGlobalsData.jset_TESTINGMODE (value) (setq UrlGlobalsData.jcell_TESTINGMODE value))
(gv-define-simple-setter UrlGlobalsData.jstatic_TESTINGMODE UrlGlobalsData.jset_TESTINGMODE)

(defvar UrlGlobalsData.jcell_TESTINGHTMLPATH :jnone)
(defun UrlGlobalsData.jstatic_TESTINGHTMLPATH ()
  (when (eq UrlGlobalsData.jcell_TESTINGHTMLPATH :jnone) (setq UrlGlobalsData.jcell_TESTINGHTMLPATH nil) (setq UrlGlobalsData.jcell_TESTINGHTMLPATH "URLGLOBALS_TESTINGHTMLPATH"))
  UrlGlobalsData.jcell_TESTINGHTMLPATH)
(defun UrlGlobalsData.jset_TESTINGHTMLPATH (value) (setq UrlGlobalsData.jcell_TESTINGHTMLPATH value))
(gv-define-simple-setter UrlGlobalsData.jstatic_TESTINGHTMLPATH UrlGlobalsData.jset_TESTINGHTMLPATH)

(defvar UrlGlobalsData.jcell_MAINPATH :jnone)
(defun UrlGlobalsData.jstatic_MAINPATH ()
  (when (eq UrlGlobalsData.jcell_MAINPATH :jnone) (setq UrlGlobalsData.jcell_MAINPATH nil) (setq UrlGlobalsData.jcell_MAINPATH "URLGLOBALS_MAINPATH"))
  UrlGlobalsData.jcell_MAINPATH)
(defun UrlGlobalsData.jset_MAINPATH (value) (setq UrlGlobalsData.jcell_MAINPATH value))
(gv-define-simple-setter UrlGlobalsData.jstatic_MAINPATH UrlGlobalsData.jset_MAINPATH)

    
(defun UrlGlobalsData.jnew_0 ()
  (let ((this (make-instance 'UrlGlobalsData)))
    (UrlGlobalsData.jinit_0 this)
    this))

(defun UrlGlobalsData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "UrlGlobalsData" "org.allbinary.globals")

