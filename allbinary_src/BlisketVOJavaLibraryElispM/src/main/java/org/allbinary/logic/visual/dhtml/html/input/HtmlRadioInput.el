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

(defclass HtmlRadioInput (HtmlValueInput)
  ((f_CHECKED :initform nil)))

    
(defun HtmlRadioInput.jnew_4 (l_before l_name l_value l_after)
  (let ((this (make-instance 'HtmlRadioInput)))
    (HtmlRadioInput.jinit_4 this l_before l_name l_value l_after)
    this))

(defun HtmlRadioInput.jinit_4 (this l_before l_name l_value l_after)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HtmlValueInput" 5 this l_before (slot-value (HtmlInputData.jm_getInstance_0) 'f_RADIO) l_name l_value l_after)
    (setf (slot-value this 'f_CHECKED) "checked") nil)))
  this)

    
(unless (fboundp 'jm_setSelected_0) (cl-defgeneric jm_setSelected_0 (this)))
(cl-defmethod jm_setSelected_0 ((this HtmlRadioInput))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote HtmlValueInput) (function jm_addAttribute_2) this (JR.lexicalField this 'f_CHECKED) (slot-value (BooleanFactory.jm_getInstance_0) 'f_TRUE_STRING)))))
(JR.inheritStatics "HtmlRadioInput" "HtmlValueInput")


(JR.classPackage "HtmlRadioInput" "org.allbinary.logic.visual.dhtml.html.input")

