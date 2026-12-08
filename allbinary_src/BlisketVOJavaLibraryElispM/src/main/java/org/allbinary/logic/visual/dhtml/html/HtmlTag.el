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

(defclass HtmlTag (JObject)
  ((f_otherAttributes :initform nil)))

    
(defun HtmlTag.jnew_0 ()
  (let ((this (make-instance 'HtmlTag)))
    (HtmlTag.jinit_0 this)
    this))

(defun HtmlTag.jinit_0 (this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_otherAttributes) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))))
  this)

    
(unless (fboundp 'jm_addAttribute_2) (cl-defgeneric jm_addAttribute_2 (this p1 p2)))
(cl-defmethod jm_addAttribute_2 ((this HtmlTag) l_key l_value)
  (let ()
    (cl-block jreturn
        (jm_put_2 (JR.lexicalField this 'f_otherAttributes) l_key l_value))))


(JR.classPackage "HtmlTag" "org.allbinary.logic.visual.dhtml.html")

