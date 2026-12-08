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

(defclass TableInterface (JObject)
  ())

(JR.registerInterfaces (quote TableInterface) (quote (BasicTableInterface ModifyTableInterface )))

(defun TableInterface.jnew_0 ()
  (let ((this (make-instance 'TableInterface)))
    (TableInterface.jinit_0 this)
    this))

(defun TableInterface.jinit_0 (this)
  this)
(JR.inheritStatics "TableInterface" "BasicTableInterface")
(JR.inheritStatics "TableInterface" "ModifyTableInterface")


(JR.classPackage "TableInterface" "admin.taghelpers")

