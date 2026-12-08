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
;;;; package org.allbinary.logic.control.validate

(defclass ValidationComponentInterface (JObject)
  ())

(JR.registerInterfaces (quote ValidationComponentInterface) (quote (TransformInterface ValidationInterface )))

(defun ValidationComponentInterface.jnew_0 ()
  (let ((this (make-instance 'ValidationComponentInterface)))
    (ValidationComponentInterface.jinit_0 this)
    this))

(defun ValidationComponentInterface.jinit_0 (this)
  this)
(JR.inheritStatics "ValidationComponentInterface" "TransformInterface")
(JR.inheritStatics "ValidationComponentInterface" "ValidationInterface")


(JR.classPackage "ValidationComponentInterface" "org.allbinary.logic.control.validate")

