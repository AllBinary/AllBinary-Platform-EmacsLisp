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

(defclass HtmlMetaAttributeValuesData (JObject)
  ((f_ABSTRACT :initform nil)
   (f_DESCRIPTION :initform nil)
   (f_KEYWORDS :initform nil)))

(defvar HtmlMetaAttributeValuesData.jcell_instance :jnone)
(defun HtmlMetaAttributeValuesData.jstatic_instance ()
  (when (eq HtmlMetaAttributeValuesData.jcell_instance :jnone) (setq HtmlMetaAttributeValuesData.jcell_instance nil) (setq HtmlMetaAttributeValuesData.jcell_instance (HtmlMetaAttributeValuesData.jnew_0)))
  HtmlMetaAttributeValuesData.jcell_instance)
(defun HtmlMetaAttributeValuesData.jset_instance (value) (setq HtmlMetaAttributeValuesData.jcell_instance value))
(gv-define-simple-setter HtmlMetaAttributeValuesData.jstatic_instance HtmlMetaAttributeValuesData.jset_instance)

    
(defun HtmlMetaAttributeValuesData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HtmlMetaAttributeValuesData.jstatic_instance)))))

    
(defun HtmlMetaAttributeValuesData.jnew_0 ()
  (let ((this (make-instance 'HtmlMetaAttributeValuesData)))
    (HtmlMetaAttributeValuesData.jinit_0 this)
    this))

(defun HtmlMetaAttributeValuesData.jinit_0 (this)
    (setf (slot-value this 'f_ABSTRACT) "abstract")
    (setf (slot-value this 'f_DESCRIPTION) "description")
    (setf (slot-value this 'f_KEYWORDS) "keywords")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "HtmlMetaAttributeValuesData" "org.allbinary.logic.visual.dhtml.html.head.meta")

