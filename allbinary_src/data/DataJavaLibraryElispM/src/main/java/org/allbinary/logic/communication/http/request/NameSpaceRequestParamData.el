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
;;;; package org.allbinary.logic.communication.http.request

(defclass NameSpaceRequestParamData (JObject)
  ())

(defvar NameSpaceRequestParamData.jcell_NAME :jnone)
(defun NameSpaceRequestParamData.jstatic_NAME ()
  (when (eq NameSpaceRequestParamData.jcell_NAME :jnone) (setq NameSpaceRequestParamData.jcell_NAME nil) (setq NameSpaceRequestParamData.jcell_NAME "NAMESPACE_REQUESTDATA_NAME"))
  NameSpaceRequestParamData.jcell_NAME)
(defun NameSpaceRequestParamData.jset_NAME (value) (setq NameSpaceRequestParamData.jcell_NAME value))
(gv-define-simple-setter NameSpaceRequestParamData.jstatic_NAME NameSpaceRequestParamData.jset_NAME)

(defvar NameSpaceRequestParamData.jcell_VALUE :jnone)
(defun NameSpaceRequestParamData.jstatic_VALUE ()
  (when (eq NameSpaceRequestParamData.jcell_VALUE :jnone) (setq NameSpaceRequestParamData.jcell_VALUE nil) (setq NameSpaceRequestParamData.jcell_VALUE "INPUT_VALUE"))
  NameSpaceRequestParamData.jcell_VALUE)
(defun NameSpaceRequestParamData.jset_VALUE (value) (setq NameSpaceRequestParamData.jcell_VALUE value))
(gv-define-simple-setter NameSpaceRequestParamData.jstatic_VALUE NameSpaceRequestParamData.jset_VALUE)

(defvar NameSpaceRequestParamData.jcell_PROPERTIES :jnone)
(defun NameSpaceRequestParamData.jstatic_PROPERTIES ()
  (when (eq NameSpaceRequestParamData.jcell_PROPERTIES :jnone) (setq NameSpaceRequestParamData.jcell_PROPERTIES nil) (setq NameSpaceRequestParamData.jcell_PROPERTIES "_PROPERTIES_"))
  NameSpaceRequestParamData.jcell_PROPERTIES)
(defun NameSpaceRequestParamData.jset_PROPERTIES (value) (setq NameSpaceRequestParamData.jcell_PROPERTIES value))
(gv-define-simple-setter NameSpaceRequestParamData.jstatic_PROPERTIES NameSpaceRequestParamData.jset_PROPERTIES)

(defvar NameSpaceRequestParamData.jcell_SEP :jnone)
(defun NameSpaceRequestParamData.jstatic_SEP ()
  (when (eq NameSpaceRequestParamData.jcell_SEP :jnone) (setq NameSpaceRequestParamData.jcell_SEP nil) (setq NameSpaceRequestParamData.jcell_SEP "_DOT_"))
  NameSpaceRequestParamData.jcell_SEP)
(defun NameSpaceRequestParamData.jset_SEP (value) (setq NameSpaceRequestParamData.jcell_SEP value))
(gv-define-simple-setter NameSpaceRequestParamData.jstatic_SEP NameSpaceRequestParamData.jset_SEP)

(defvar NameSpaceRequestParamData.jcell_PROPERTIESSEPARATOR :jnone)
(defun NameSpaceRequestParamData.jstatic_PROPERTIESSEPARATOR ()
  (when (eq NameSpaceRequestParamData.jcell_PROPERTIESSEPARATOR :jnone) (setq NameSpaceRequestParamData.jcell_PROPERTIESSEPARATOR nil) (setq NameSpaceRequestParamData.jcell_PROPERTIESSEPARATOR "_PROPDOT_"))
  NameSpaceRequestParamData.jcell_PROPERTIESSEPARATOR)
(defun NameSpaceRequestParamData.jset_PROPERTIESSEPARATOR (value) (setq NameSpaceRequestParamData.jcell_PROPERTIESSEPARATOR value))
(gv-define-simple-setter NameSpaceRequestParamData.jstatic_PROPERTIESSEPARATOR NameSpaceRequestParamData.jset_PROPERTIESSEPARATOR)

(defvar NameSpaceRequestParamData.jcell_DOCUMENT :jnone)
(defun NameSpaceRequestParamData.jstatic_DOCUMENT ()
  (when (eq NameSpaceRequestParamData.jcell_DOCUMENT :jnone) (setq NameSpaceRequestParamData.jcell_DOCUMENT nil) (setq NameSpaceRequestParamData.jcell_DOCUMENT "NAMESPACE_REQUESTDATA_DOCUMENT"))
  NameSpaceRequestParamData.jcell_DOCUMENT)
(defun NameSpaceRequestParamData.jset_DOCUMENT (value) (setq NameSpaceRequestParamData.jcell_DOCUMENT value))
(gv-define-simple-setter NameSpaceRequestParamData.jstatic_DOCUMENT NameSpaceRequestParamData.jset_DOCUMENT)

    
(defun NameSpaceRequestParamData.jnew_0 ()
  (let ((this (make-instance 'NameSpaceRequestParamData)))
    (NameSpaceRequestParamData.jinit_0 this)
    this))

(defun NameSpaceRequestParamData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "NameSpaceRequestParamData" "org.allbinary.logic.communication.http.request")

