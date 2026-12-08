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
;;;; package org.allbinary.graphics.form.item.validation

(defclass TextItemVisitor (Visitor)
  ())

    
(defun TextItemVisitor.jnew_0 ()
  (let ((this (make-instance 'TextItemVisitor)))
    (TextItemVisitor.jinit_0 this)
    this))

(defun TextItemVisitor.jinit_0 (this)
  (JR.superInit "Visitor" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this TextItemVisitor) l_anyType)
  (let (l_value)
    (cl-block jreturn
        (setf l_value l_anyType)
        (if (< (length l_value) 2)
            (progn
            (cl-return-from jreturn (slot-value (BooleanFactory.jm_getInstance_0) 'f_TRUE)))
            (progn
            (cl-return-from jreturn (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))))))
(JR.inheritStatics "TextItemVisitor" "Visitor")


(JR.classPackage "TextItemVisitor" "org.allbinary.graphics.form.item.validation")

