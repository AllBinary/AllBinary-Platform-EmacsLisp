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
;;;; package org.allbinary.logic.visual.dhtml.html.input

(defclass HtmlInputData (JObject)
  ((f_TEXT :initform nil)
   (f_RADIO :initform nil)
   (f_CHECKBOX :initform nil)
   (f_HIDDEN :initform nil)
   (f_IMAGE :initform nil)
   (f_PASSWORD :initform nil)
   (f_RESET :initform nil)
   (f_SUBMIT :initform nil)
   (f_TYPES :initform nil)))

(defvar HtmlInputData.jcell_instance :jnone)
(defun HtmlInputData.jstatic_instance ()
  (when (eq HtmlInputData.jcell_instance :jnone) (setq HtmlInputData.jcell_instance nil) (setq HtmlInputData.jcell_instance (HtmlInputData.jnew_0)))
  HtmlInputData.jcell_instance)
(defun HtmlInputData.jset_instance (value) (setq HtmlInputData.jcell_instance value))
(gv-define-simple-setter HtmlInputData.jstatic_instance HtmlInputData.jset_instance)

(defun HtmlInputData.jnew_0 ()
  (let ((this (make-instance 'HtmlInputData)))
    (HtmlInputData.jinit_0 this)
    this))

(defun HtmlInputData.jinit_0 (this)
    (setf (slot-value this 'f_TEXT) "text")
    (setf (slot-value this 'f_RADIO) "radio")
    (setf (slot-value this 'f_CHECKBOX) "checkbox")
    (setf (slot-value this 'f_HIDDEN) "hidden")
    (setf (slot-value this 'f_IMAGE) "image")
    (setf (slot-value this 'f_PASSWORD) "password")
    (setf (slot-value this 'f_RESET) "reset")
    (setf (slot-value this 'f_SUBMIT) "submit")
    (setf (slot-value this 'f_TYPES) (vector (JR.lexicalField this 'f_TEXT) (JR.lexicalField this 'f_RADIO) (JR.lexicalField this 'f_CHECKBOX) (JR.lexicalField this 'f_HIDDEN) (JR.lexicalField this 'f_IMAGE) (JR.lexicalField this 'f_PASSWORD) (JR.lexicalField this 'f_RADIO) (JR.lexicalField this 'f_RESET) (JR.lexicalField this 'f_SUBMIT)))
  this)

    
(defun HtmlInputData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HtmlInputData.jstatic_instance)))))


(JR.classPackage "HtmlInputData" "org.allbinary.logic.visual.dhtml.html.input")

