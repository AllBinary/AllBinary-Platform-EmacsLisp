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
;;;; package org.allbinary.logic.math

(defclass PrimitiveIntUtil (JObject)
  ())

    
(defun PrimitiveIntUtil.jnew_0 ()
  (let ((this (make-instance 'PrimitiveIntUtil)))
    (PrimitiveIntUtil.jinit_0 this)
    this))

(defun PrimitiveIntUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun PrimitiveIntUtil.jm_getArrayInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_INT_ARRAY)))))

    
(defun PrimitiveIntUtil.jm_getTwoDimensionalArrayInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_INT_ARRAY_ARRAY)))))


(JR.classPackage "PrimitiveIntUtil" "org.allbinary.logic.math")

