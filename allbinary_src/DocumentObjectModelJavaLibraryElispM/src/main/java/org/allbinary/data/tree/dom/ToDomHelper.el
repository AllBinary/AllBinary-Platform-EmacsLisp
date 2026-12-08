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
;;;; package org.allbinary.data.tree.dom

(defclass ToDomHelper (JObject)
  ())

    
(defun ToDomHelper.jnew_0 ()
  (let ((this (make-instance 'ToDomHelper)))
    (ToDomHelper.jinit_0 this)
    this))

(defun ToDomHelper.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ToDomHelper.jm_convertNull_1 (l_value)
  (let ()
    (cl-block jreturn
        (if (null l_value)
            (progn
            (setf l_value (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING))))
        (cl-return-from jreturn l_value))))


(JR.classPackage "ToDomHelper" "org.allbinary.data.tree.dom")

