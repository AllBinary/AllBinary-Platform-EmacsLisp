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
;;;; package org.allbinary.logic.control.sort

(defclass StringComparator (JObject)
  ())

(JR.registerInterfaces (quote StringComparator) (quote (Comparator )))

    
(defun StringComparator.jnew_0 ()
  (let ((this (make-instance 'StringComparator)))
    (StringComparator.jinit_0 this)
    this))

(defun StringComparator.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_compare_2) (cl-defgeneric jm_compare_2 (this p1 p2)))
(cl-defmethod jm_compare_2 ((this StringComparator) l_anyType l_object2)
  (let (l_string l_string2)
    (cl-block jreturn
        (setf l_string l_anyType)
        (setf l_string2 l_object2)
        (cl-return-from jreturn (JR.compareTo l_string l_string2)))))
(JR.inheritStatics "StringComparator" "Comparator")


(JR.classPackage "StringComparator" "org.allbinary.logic.control.sort")

