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

(defclass TagHelperFactory (JObject)
  ((f_commonStrings :initform nil)))

(JR.registerInterfaces (quote TagHelperFactory) (quote (TagHelperFactoryInterface )))

(defun TagHelperFactory.jnew_0 ()
  (let ((this (make-instance 'TagHelperFactory)))
    (TagHelperFactory.jinit_0 this)
    this))

(defun TagHelperFactory.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this TagHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "TagHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "TagHelperFactory" "admin.taghelpers")

