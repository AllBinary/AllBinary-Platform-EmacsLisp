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

(defclass HtmlTags (JObject)
  ((f_htmlTagVector :initform nil)))

    
(defun HtmlTags.jnew_0 ()
  (let ((this (make-instance 'HtmlTags)))
    (HtmlTags.jinit_0 this)
    this))

(defun HtmlTags.jinit_0 (this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_htmlTagVector) (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this HtmlTags) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_htmlTagVector) l_index)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this HtmlTags) l_htmlTag)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_htmlTagVector) l_htmlTag))))

    
(unless (fboundp 'jm_size_0) (cl-defgeneric jm_size_0 (this)))
(cl-defmethod jm_size_0 ((this HtmlTags))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_size_0 (JR.lexicalField this 'f_htmlTagVector))))))


(JR.classPackage "HtmlTags" "org.allbinary.logic.visual.dhtml.html")

