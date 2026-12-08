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
;;;; package org.allbinary.logic.math.permutations

(defclass ComparableObject (JObject)
  ())

(JR.registerInterfaces (quote ComparableObject) (quote (Comparable )))

(defun ComparableObject.jnew_0 ()
  (let ((this (make-instance 'ComparableObject)))
    (ComparableObject.jinit_0 this)
    this))

(defun ComparableObject.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_compareTo_1) (cl-defgeneric jm_compareTo_1 (this p1)))
(cl-defmethod jm_compareTo_1 ((this ComparableObject) l_anyType)
  (let ()
    (cl-block jreturn
        (if (< (jm_hashCode_1 (TsUtil.jm_getInstance_0) this) (jm_hashCode_1 (TsUtil.jm_getInstance_0) l_anyType))
            (progn
            (cl-return-from jreturn (JR.i32 (- 1))))
            (if (> (jm_hashCode_1 (TsUtil.jm_getInstance_0) this) (jm_hashCode_1 (TsUtil.jm_getInstance_0) l_anyType))
            (progn
            (cl-return-from jreturn 1))))
        (cl-return-from jreturn 0))))
(JR.inheritStatics "ComparableObject" "Comparable")


(JR.classPackage "ComparableObject" "org.allbinary.logic.math.permutations")

