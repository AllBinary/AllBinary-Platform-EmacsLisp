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

(defclass HtmlMetasData (JObject)
  ((f_NAME :initform nil)))

(defvar HtmlMetasData.jcell_instance :jnone)
(defun HtmlMetasData.jstatic_instance ()
  (when (eq HtmlMetasData.jcell_instance :jnone) (setq HtmlMetasData.jcell_instance nil) (setq HtmlMetasData.jcell_instance (HtmlMetasData.jnew_0)))
  HtmlMetasData.jcell_instance)
(defun HtmlMetasData.jset_instance (value) (setq HtmlMetasData.jcell_instance value))
(gv-define-simple-setter HtmlMetasData.jstatic_instance HtmlMetasData.jset_instance)

    
(defun HtmlMetasData.jnew_0 ()
  (let ((this (make-instance 'HtmlMetasData)))
    (HtmlMetasData.jinit_0 this)
    this))

(defun HtmlMetasData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "HTMLMETAS_NAME")
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun HtmlMetasData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HtmlMetasData.jstatic_instance)))))


(JR.classPackage "HtmlMetasData" "org.allbinary.logic.visual.dhtml.html.head.meta")

