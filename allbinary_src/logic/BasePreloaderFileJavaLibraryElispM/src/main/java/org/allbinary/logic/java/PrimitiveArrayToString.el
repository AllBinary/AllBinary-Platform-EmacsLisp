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
;;;; package org.allbinary.logic.java

(defclass PrimitiveArrayToString (JObject)
  ())

(defun PrimitiveArrayToString.jnew_0 ()
  (let ((this (make-instance 'PrimitiveArrayToString)))
    (PrimitiveArrayToString.jinit_0 this)
    this))

(defun PrimitiveArrayToString.jinit_0 (this)
  this)

    
(defun PrimitiveArrayToString.jm_toString_1 (l_floats)
  (let (l_stringBuffer l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_floats))
                (cl-block jcontinue
            (jm_appendfloat_1 l_stringBuffer (aref l_floats l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "PrimitiveArrayToString" "org.allbinary.logic.java")

