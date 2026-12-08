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
;;;; package admin.taghelpers

(defclass TagHelper (JObject)
  ((f_commonStrings :initform nil)))

(JR.registerInterfaces (quote TagHelper) (quote (TagHelperInterface )))

(defun TagHelper.jnew_0 ()
  (let ((this (make-instance 'TagHelper)))
    (TagHelper.jinit_0 this)
    this))

(defun TagHelper.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)
(JR.inheritStatics "TagHelper" "TagHelperInterface")


(JR.classPackage "TagHelper" "admin.taghelpers")

