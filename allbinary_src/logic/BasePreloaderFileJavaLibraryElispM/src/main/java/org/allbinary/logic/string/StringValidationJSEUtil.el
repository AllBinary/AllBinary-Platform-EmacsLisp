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
;;;; package org.allbinary.logic.string

(defclass StringValidationJSEUtil (JObject)
  ())

    
(defun StringValidationJSEUtil.jnew_0 ()
  (let ((this (make-instance 'StringValidationJSEUtil)))
    (StringValidationJSEUtil.jinit_0 this)
    this))

(defun StringValidationJSEUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun StringValidationJSEUtil.jm_isBlank_1 (l_string)
  (let (l_len l_c l_i)
    (cl-block jreturn
        (setf l_len (length l_string))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_len)
                (cl-block jcontinue
            (setf l_c (JR.charAt l_string l_i))
            (if (eq (Character.jm_isWhitespace_1 l_c) nil)
                (progn
                (cl-return-from jreturn nil))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn t))))


(JR.classPackage "StringValidationJSEUtil" "org.allbinary.logic.string")

