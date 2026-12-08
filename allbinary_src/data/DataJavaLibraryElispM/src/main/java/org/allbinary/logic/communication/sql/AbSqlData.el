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
;;;; package org.allbinary.logic.communication.sql

(defclass AbSqlData (JObject)
  ())

(defvar AbSqlData.jcell_ANYSINGLECHARACTERMATCH :jnone)
(defun AbSqlData.jstatic_ANYSINGLECHARACTERMATCH ()
  (when (eq AbSqlData.jcell_ANYSINGLECHARACTERMATCH :jnone) (setq AbSqlData.jcell_ANYSINGLECHARACTERMATCH nil) (setq AbSqlData.jcell_ANYSINGLECHARACTERMATCH "_"))
  AbSqlData.jcell_ANYSINGLECHARACTERMATCH)
(defun AbSqlData.jset_ANYSINGLECHARACTERMATCH (value) (setq AbSqlData.jcell_ANYSINGLECHARACTERMATCH value))
(gv-define-simple-setter AbSqlData.jstatic_ANYSINGLECHARACTERMATCH AbSqlData.jset_ANYSINGLECHARACTERMATCH)

(defvar AbSqlData.jcell_ANYMULTICHARACTERMATCH :jnone)
(defun AbSqlData.jstatic_ANYMULTICHARACTERMATCH ()
  (when (eq AbSqlData.jcell_ANYMULTICHARACTERMATCH :jnone) (setq AbSqlData.jcell_ANYMULTICHARACTERMATCH nil) (setq AbSqlData.jcell_ANYMULTICHARACTERMATCH "%"))
  AbSqlData.jcell_ANYMULTICHARACTERMATCH)
(defun AbSqlData.jset_ANYMULTICHARACTERMATCH (value) (setq AbSqlData.jcell_ANYMULTICHARACTERMATCH value))
(gv-define-simple-setter AbSqlData.jstatic_ANYMULTICHARACTERMATCH AbSqlData.jset_ANYMULTICHARACTERMATCH)

(defvar AbSqlData.jcell_MAXNUM :jnone)
(defun AbSqlData.jstatic_MAXNUM ()
  (when (eq AbSqlData.jcell_MAXNUM :jnone) (setq AbSqlData.jcell_MAXNUM 0) (setq AbSqlData.jcell_MAXNUM 19))
  AbSqlData.jcell_MAXNUM)
(defun AbSqlData.jset_MAXNUM (value) (setq AbSqlData.jcell_MAXNUM value))
(gv-define-simple-setter AbSqlData.jstatic_MAXNUM AbSqlData.jset_MAXNUM)

(defvar AbSqlData.jcell_MINSTRING :jnone)
(defun AbSqlData.jstatic_MINSTRING ()
  (when (eq AbSqlData.jcell_MINSTRING :jnone) (setq AbSqlData.jcell_MINSTRING 0) (setq AbSqlData.jcell_MINSTRING 1))
  AbSqlData.jcell_MINSTRING)
(defun AbSqlData.jset_MINSTRING (value) (setq AbSqlData.jcell_MINSTRING value))
(gv-define-simple-setter AbSqlData.jstatic_MINSTRING AbSqlData.jset_MINSTRING)

(defvar AbSqlData.jcell_MAXSTRING :jnone)
(defun AbSqlData.jstatic_MAXSTRING ()
  (when (eq AbSqlData.jcell_MAXSTRING :jnone) (setq AbSqlData.jcell_MAXSTRING 0) (setq AbSqlData.jcell_MAXSTRING 255))
  AbSqlData.jcell_MAXSTRING)
(defun AbSqlData.jset_MAXSTRING (value) (setq AbSqlData.jcell_MAXSTRING value))
(gv-define-simple-setter AbSqlData.jstatic_MAXSTRING AbSqlData.jset_MAXSTRING)

(defvar AbSqlData.jcell_MAXBLOB :jnone)
(defun AbSqlData.jstatic_MAXBLOB ()
  (when (eq AbSqlData.jcell_MAXBLOB :jnone) (setq AbSqlData.jcell_MAXBLOB 0) (setq AbSqlData.jcell_MAXBLOB 32000))
  AbSqlData.jcell_MAXBLOB)
(defun AbSqlData.jset_MAXBLOB (value) (setq AbSqlData.jcell_MAXBLOB value))
(gv-define-simple-setter AbSqlData.jstatic_MAXBLOB AbSqlData.jset_MAXBLOB)

    
(defun AbSqlData.jnew_0 ()
  (let ((this (make-instance 'AbSqlData)))
    (AbSqlData.jinit_0 this)
    this))

(defun AbSqlData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "AbSqlData" "org.allbinary.logic.communication.sql")

