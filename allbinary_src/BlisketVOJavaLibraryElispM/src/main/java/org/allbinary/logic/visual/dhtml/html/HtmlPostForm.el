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
;;;; package org.allbinary.logic.visual.dhtml.html

(defclass HtmlPostForm (HtmlForm)
  ())

    
(defun HtmlPostForm.jnew_1 (l_action)
  (let ((this (make-instance 'HtmlPostForm)))
    (HtmlPostForm.jinit_1 this l_action)
    this))

(defun HtmlPostForm.jinit_1 (this l_action)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HtmlForm" 1 this l_action) nil)
        (jm_setPost_0 this)))
  this)
(JR.inheritStatics "HtmlPostForm" "HtmlForm")


(JR.classPackage "HtmlPostForm" "org.allbinary.logic.visual.dhtml.html")

