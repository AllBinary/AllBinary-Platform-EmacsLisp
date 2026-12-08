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

(defclass HtmlMetaAttributeDataFactory (JObject)
  ((f_NAME :initform nil)
   (f_HTTP_EQUIV :initform nil)
   (f_CONTENT :initform nil)))

(defvar HtmlMetaAttributeDataFactory.jcell_instance :jnone)
(defun HtmlMetaAttributeDataFactory.jstatic_instance ()
  (when (eq HtmlMetaAttributeDataFactory.jcell_instance :jnone) (setq HtmlMetaAttributeDataFactory.jcell_instance nil) (setq HtmlMetaAttributeDataFactory.jcell_instance (HtmlMetaAttributeDataFactory.jnew_0)))
  HtmlMetaAttributeDataFactory.jcell_instance)
(defun HtmlMetaAttributeDataFactory.jset_instance (value) (setq HtmlMetaAttributeDataFactory.jcell_instance value))
(gv-define-simple-setter HtmlMetaAttributeDataFactory.jstatic_instance HtmlMetaAttributeDataFactory.jset_instance)

    
(defun HtmlMetaAttributeDataFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HtmlMetaAttributeDataFactory.jstatic_instance)))))

    
(defun HtmlMetaAttributeDataFactory.jnew_0 ()
  (let ((this (make-instance 'HtmlMetaAttributeDataFactory)))
    (HtmlMetaAttributeDataFactory.jinit_0 this)
    this))

(defun HtmlMetaAttributeDataFactory.jinit_0 (this)
    (setf (slot-value this 'f_NAME) (HtmlMetaAttributeData.jnew_2 0 "HTMLMETA_ATTRIBUTE_NAME"))
    (setf (slot-value this 'f_HTTP_EQUIV) (HtmlMetaAttributeData.jnew_2 1 "HTMLMETA_ATTRIBUTE_HTTPEQUIV"))
    (setf (slot-value this 'f_CONTENT) (HtmlMetaAttributeData.jnew_2 2 "HTMLMETA_ATTRIBUTE_CONTENT"))
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "HtmlMetaAttributeDataFactory" "org.allbinary.logic.visual.dhtml.html.head.meta")

