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

(defclass HtmlPasswordInput (HtmlLengthInput)
  ())

    
(defun HtmlPasswordInput.jnew_4 (l_before l_name l_value l_after)
  (let ((this (make-instance 'HtmlPasswordInput)))
    (HtmlPasswordInput.jinit_4 this l_before l_name l_value l_after)
    this))

(defun HtmlPasswordInput.jinit_4 (this l_before l_name l_value l_after)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HtmlLengthInput" 5 this l_before (slot-value (HtmlInputData.jm_getInstance_0) 'f_PASSWORD) l_name l_value l_after) nil)
        (jm_setSize_1 this 32)
        (jm_setMaxLength_1 this 128)))
  this)
(JR.inheritStatics "HtmlPasswordInput" "HtmlLengthInput")


(JR.classPackage "HtmlPasswordInput" "org.allbinary.logic.visual.dhtml.html.input")

