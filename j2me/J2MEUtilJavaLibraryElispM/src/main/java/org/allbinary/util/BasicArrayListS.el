;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.util

(defclass BasicArrayListS (BasicArrayList)
  ())

    
(defun BasicArrayListS.jnew_1 (l_size)
  (let ((this (make-instance 'BasicArrayListS)))
    (BasicArrayListS.jinit_1 this l_size)
    this))

(defun BasicArrayListS.jinit_1 (this l_size)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicArrayList" 1 this (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT_ARRAY)) nil)
        (if (< l_size 0)
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Init Size Exception: ") l_size))))))
        (setf (JR.lexicalField this 'f_objectArray) (JR.newArray nil l_size))))
  this)
(JR.inheritStatics "BasicArrayListS" "BasicArrayList")


(JR.classPackage "BasicArrayListS" "org.allbinary.util")

