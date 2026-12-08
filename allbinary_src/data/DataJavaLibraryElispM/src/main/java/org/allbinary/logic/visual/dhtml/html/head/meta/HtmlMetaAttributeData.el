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

(defclass HtmlMetaAttributeData (JObject)
  ((f_id :initform 0)
   (f_name :initform nil)))

    
(defun HtmlMetaAttributeData.jnew_2 (l_id l_value)
  (let ((this (make-instance 'HtmlMetaAttributeData)))
    (HtmlMetaAttributeData.jinit_2 this l_id l_value)
    this))

(defun HtmlMetaAttributeData.jinit_2 (this l_id l_value)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_value)
        (setf (JR.lexicalField this 'f_id) l_id)))
  this)

    
(unless (fboundp 'jm_equals_1) (cl-defgeneric jm_equals_1 (this p1)))
(cl-defmethod jm_equals_1 ((this HtmlMetaAttributeData) l_htmlMetaAttributeData)
  (let ()
    (cl-block jreturn
        (if (eq (slot-value l_htmlMetaAttributeData 'f_id) (JR.lexicalField this 'f_id))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this HtmlMetaAttributeData))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))


(JR.classPackage "HtmlMetaAttributeData" "org.allbinary.logic.visual.dhtml.html.head.meta")

