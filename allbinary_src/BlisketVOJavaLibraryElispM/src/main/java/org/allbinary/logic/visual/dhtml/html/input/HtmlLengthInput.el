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

(defclass HtmlLengthInput (HtmlValueInput)
  ((f_MAXLENGTH :initform nil)
   (f_SIZE :initform nil)
   (f_length :initform nil)
   (f_size :initform nil)))

    
(defun HtmlLengthInput.jnew_5 (l_before l_type l_name l_value l_after)
  (let ((this (make-instance 'HtmlLengthInput)))
    (HtmlLengthInput.jinit_5 this l_before l_type l_name l_value l_after)
    this))

(defun HtmlLengthInput.jinit_5 (this l_before l_type l_name l_value l_after)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HtmlValueInput" 5 this l_before l_type l_name l_value l_after)
    (setf (slot-value this 'f_MAXLENGTH) "MAXLENGTH")
    (setf (slot-value this 'f_SIZE) "SIZE")
    
     nil)))
  this)

    
(unless (fboundp 'jm_setMaxLength_1) (cl-defgeneric jm_setMaxLength_1 (this p1)))
(cl-defmethod jm_setMaxLength_1 ((this HtmlLengthInput) l_length)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_length) (JR.newString (jm_toString_0 l_length)))
        (jm_addAttribute_2 this (JR.lexicalField this 'f_MAXLENGTH) (JR.lexicalField this 'f_length)))))

    
(unless (fboundp 'jm_setSize_1) (cl-defgeneric jm_setSize_1 (this p1)))
(cl-defmethod jm_setSize_1 ((this HtmlLengthInput) l_size)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_size) (JR.newString (jm_toString_0 l_size)))
        (jm_addAttribute_2 this (JR.lexicalField this 'f_MAXLENGTH) (JR.lexicalField this 'f_size)))))
(JR.inheritStatics "HtmlLengthInput" "HtmlValueInput")


(JR.classPackage "HtmlLengthInput" "org.allbinary.logic.visual.dhtml.html.input")

