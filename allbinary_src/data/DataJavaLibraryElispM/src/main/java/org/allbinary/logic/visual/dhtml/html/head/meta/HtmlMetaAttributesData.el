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

(defclass HtmlMetaAttributesData (JObject)
  ((f_NAME_VALUE :initform nil)
   (f_HTTP_EQUIV_VALUE :initform nil)))

(defvar HtmlMetaAttributesData.jcell_instance :jnone)
(defun HtmlMetaAttributesData.jstatic_instance ()
  (when (eq HtmlMetaAttributesData.jcell_instance :jnone) (setq HtmlMetaAttributesData.jcell_instance nil) (setq HtmlMetaAttributesData.jcell_instance (HtmlMetaAttributesData.jnew_0)))
  HtmlMetaAttributesData.jcell_instance)
(defun HtmlMetaAttributesData.jset_instance (value) (setq HtmlMetaAttributesData.jcell_instance value))
(gv-define-simple-setter HtmlMetaAttributesData.jstatic_instance HtmlMetaAttributesData.jset_instance)

    
(defun HtmlMetaAttributesData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HtmlMetaAttributesData.jstatic_instance)))))

    
(defun HtmlMetaAttributesData.jnew_0 ()
  (let ((this (make-instance 'HtmlMetaAttributesData)))
    (HtmlMetaAttributesData.jinit_0 this)
    this))

(defun HtmlMetaAttributesData.jinit_0 (this)
    (setf (slot-value this 'f_NAME_VALUE) "name")
    (setf (slot-value this 'f_HTTP_EQUIV_VALUE) "http-equiv")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "HtmlMetaAttributesData" "org.allbinary.logic.visual.dhtml.html.head.meta")

