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
;;;; package org.allbinary.logic.visual.dhtml.html.name

(defclass HtmlNameMathData (JObject)
  ((f_EQUALS :initform nil)
   (f_PLUS :initform nil)
   (f_MINUS :initform nil)
   (f_DIVIDE :initform nil)
   (f_MULTIPLY :initform nil)))

(defvar HtmlNameMathData.jcell_instance :jnone)
(defun HtmlNameMathData.jstatic_instance ()
  (when (eq HtmlNameMathData.jcell_instance :jnone) (setq HtmlNameMathData.jcell_instance nil) (setq HtmlNameMathData.jcell_instance (HtmlNameMathData.jnew_0)))
  HtmlNameMathData.jcell_instance)
(defun HtmlNameMathData.jset_instance (value) (setq HtmlNameMathData.jcell_instance value))
(gv-define-simple-setter HtmlNameMathData.jstatic_instance HtmlNameMathData.jset_instance)

    
(defun HtmlNameMathData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HtmlNameMathData.jstatic_instance)))))

    
(defun HtmlNameMathData.jnew_0 ()
  (let ((this (make-instance 'HtmlNameMathData)))
    (HtmlNameMathData.jinit_0 this)
    this))

(defun HtmlNameMathData.jinit_0 (this)
    (setf (slot-value this 'f_EQUALS) "_EQUALS_")
    (setf (slot-value this 'f_PLUS) "_PLUS_")
    (setf (slot-value this 'f_MINUS) "_MINUS_")
    (setf (slot-value this 'f_DIVIDE) "_DIVIDE_")
    (setf (slot-value this 'f_MULTIPLY) "_MULTIPLY_")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "HtmlNameMathData" "org.allbinary.logic.visual.dhtml.html.name")

