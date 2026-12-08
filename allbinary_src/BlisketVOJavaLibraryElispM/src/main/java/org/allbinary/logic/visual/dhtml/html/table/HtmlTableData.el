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
;;;; package org.allbinary.logic.visual.dhtml.html.table

(defclass HtmlTableData (JObject)
  ((f_LEFT :initform nil)
   (f_RIGHT :initform nil)
   (f_NONE :initform nil)
   (f_TOP :initform nil)
   (f_BOTTOM :initform nil)
   (f_TOPBOT :initform nil)
   (f_SIDES :initform nil)
   (f_ALL :initform nil)
   (f_BORDERED :initform nil)
   (f_BASIC :initform nil)
   (f_ROWS :initform nil)
   (f_FRAMES :initform nil)))

(defvar HtmlTableData.jcell_instance :jnone)
(defun HtmlTableData.jstatic_instance ()
  (when (eq HtmlTableData.jcell_instance :jnone) (setq HtmlTableData.jcell_instance nil) (setq HtmlTableData.jcell_instance (HtmlTableData.jnew_0)))
  HtmlTableData.jcell_instance)
(defun HtmlTableData.jset_instance (value) (setq HtmlTableData.jcell_instance value))
(gv-define-simple-setter HtmlTableData.jstatic_instance HtmlTableData.jset_instance)

(defun HtmlTableData.jnew_0 ()
  (let ((this (make-instance 'HtmlTableData)))
    (HtmlTableData.jinit_0 this)
    this))

(defun HtmlTableData.jinit_0 (this)
    (setf (slot-value this 'f_LEFT) (slot-value (CommonStrings.jm_getInstance_0) 'f_LEFT))
    (setf (slot-value this 'f_RIGHT) (slot-value (CommonStrings.jm_getInstance_0) 'f_RIGHT))
    (setf (slot-value this 'f_NONE) "none")
    (setf (slot-value this 'f_TOP) "top")
    (setf (slot-value this 'f_BOTTOM) "bottom")
    (setf (slot-value this 'f_TOPBOT) "topbot")
    (setf (slot-value this 'f_SIDES) "sides")
    (setf (slot-value this 'f_ALL) "all")
    (setf (slot-value this 'f_BORDERED) "border")
    (setf (slot-value this 'f_BASIC) "basic")
    (setf (slot-value this 'f_ROWS) "rows")
    (setf (slot-value this 'f_FRAMES) (vector (JR.lexicalField this 'f_NONE) (JR.lexicalField this 'f_TOP) (JR.lexicalField this 'f_BOTTOM) (JR.lexicalField this 'f_TOPBOT) (JR.lexicalField this 'f_SIDES) (JR.lexicalField this 'f_ALL) (JR.lexicalField this 'f_BORDERED)))
  this)

    
(defun HtmlTableData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HtmlTableData.jstatic_instance)))))


(JR.classPackage "HtmlTableData" "org.allbinary.logic.visual.dhtml.html.table")

