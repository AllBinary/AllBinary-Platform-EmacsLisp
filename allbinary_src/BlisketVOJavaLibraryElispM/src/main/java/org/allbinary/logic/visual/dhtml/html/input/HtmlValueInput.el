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

(defclass HtmlValueInput (HtmlInput)
  ((f_value :initform nil)
   (f_VALUE :initform nil)))

    
(defun HtmlValueInput.jnew_5 (l_before l_type l_name l_value l_after)
  (let ((this (make-instance 'HtmlValueInput)))
    (HtmlValueInput.jinit_5 this l_before l_type l_name l_value l_after)
    this))

(defun HtmlValueInput.jinit_5 (this l_before l_type l_name l_value l_after)
  (let (l_stringUtil)
    (cl-block jreturn
        (progn (JR.superInit "HtmlInput" 4 this l_before l_type l_name l_after)
    
    (setf (slot-value this 'f_VALUE) "VALUE") nil)
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_value) (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_addAttribute_2 this (JR.lexicalField this 'f_VALUE) l_value)))
  this)
(JR.inheritStatics "HtmlValueInput" "HtmlInput")


(JR.classPackage "HtmlValueInput" "org.allbinary.logic.visual.dhtml.html.input")

