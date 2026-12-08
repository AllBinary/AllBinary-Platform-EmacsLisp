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
;;;; package admin.taghelpers

(defclass TagHelperFactoryInterface (JObject)
  ())

(defun TagHelperFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'TagHelperFactoryInterface)))
    (TagHelperFactoryInterface.jinit_0 this)
    this))

(defun TagHelperFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this TagHelperFactoryInterface) l_hashMap l_pageContext)
  (JR.throw (JR.newException "AbstractMethodError" "getInstance")))


(JR.classPackage "TagHelperFactoryInterface" "admin.taghelpers")

