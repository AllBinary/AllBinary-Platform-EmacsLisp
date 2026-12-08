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
;;;; package org.allbinary.logic.visual.dhtml.html.head.meta

(defclass HtmlMetaData (JObject)
  ((f_NAME :initform nil)
   (f_LABEL :initform nil)
   (f_VALUE :initform nil)))

(defvar HtmlMetaData.jcell_instance :jnone)
(defun HtmlMetaData.jstatic_instance ()
  (when (eq HtmlMetaData.jcell_instance :jnone) (setq HtmlMetaData.jcell_instance nil) (setq HtmlMetaData.jcell_instance (HtmlMetaData.jnew_0)))
  HtmlMetaData.jcell_instance)
(defun HtmlMetaData.jset_instance (value) (setq HtmlMetaData.jcell_instance value))
(gv-define-simple-setter HtmlMetaData.jstatic_instance HtmlMetaData.jset_instance)

    
(defun HtmlMetaData.jnew_0 ()
  (let ((this (make-instance 'HtmlMetaData)))
    (HtmlMetaData.jinit_0 this)
    this))

(defun HtmlMetaData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "HTMLMETA_NAME")
    (setf (slot-value this 'f_LABEL) "HTMLMETA_LABEL")
    (setf (slot-value this 'f_VALUE) "meta")
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun HtmlMetaData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HtmlMetaData.jstatic_instance)))))


(JR.classPackage "HtmlMetaData" "org.allbinary.logic.visual.dhtml.html.head.meta")

