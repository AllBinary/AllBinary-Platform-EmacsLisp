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

(defclass RequestData (JObject)
  ())

(defvar RequestData.jcell_REQUEST :jnone)
(defun RequestData.jstatic_REQUEST ()
  (when (eq RequestData.jcell_REQUEST :jnone) (setq RequestData.jcell_REQUEST nil) (setq RequestData.jcell_REQUEST "REQUESTDATA_REQUEST"))
  RequestData.jcell_REQUEST)
(defun RequestData.jset_REQUEST (value) (setq RequestData.jcell_REQUEST value))
(gv-define-simple-setter RequestData.jstatic_REQUEST RequestData.jset_REQUEST)

(defvar RequestData.jcell_PARAMETER :jnone)
(defun RequestData.jstatic_PARAMETER ()
  (when (eq RequestData.jcell_PARAMETER :jnone) (setq RequestData.jcell_PARAMETER nil) (setq RequestData.jcell_PARAMETER "REQUESTDATA_PARAMETER"))
  RequestData.jcell_PARAMETER)
(defun RequestData.jset_PARAMETER (value) (setq RequestData.jcell_PARAMETER value))
(gv-define-simple-setter RequestData.jstatic_PARAMETER RequestData.jset_PARAMETER)

(defvar RequestData.jcell_VIEWS :jnone)
(defun RequestData.jstatic_VIEWS ()
  (when (eq RequestData.jcell_VIEWS :jnone) (setq RequestData.jcell_VIEWS nil) (setq RequestData.jcell_VIEWS "REQUESTDATA_VIEWS"))
  RequestData.jcell_VIEWS)
(defun RequestData.jset_VIEWS (value) (setq RequestData.jcell_VIEWS value))
(gv-define-simple-setter RequestData.jstatic_VIEWS RequestData.jset_VIEWS)

(defvar RequestData.jcell_VISITORS :jnone)
(defun RequestData.jstatic_VISITORS ()
  (when (eq RequestData.jcell_VISITORS :jnone) (setq RequestData.jcell_VISITORS nil) (setq RequestData.jcell_VISITORS "REQUESTDATA_VISITORS"))
  RequestData.jcell_VISITORS)
(defun RequestData.jset_VISITORS (value) (setq RequestData.jcell_VISITORS value))
(gv-define-simple-setter RequestData.jstatic_VISITORS RequestData.jset_VISITORS)

    
(defun RequestData.jnew_0 ()
  (let ((this (make-instance 'RequestData)))
    (RequestData.jinit_0 this)
    this))

(defun RequestData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "RequestData" "org.allbinary.logic.communication.http.request")

