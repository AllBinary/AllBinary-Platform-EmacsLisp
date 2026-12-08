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
;;;; package org.allbinary.logic.control.contraints.size

(defclass SizeConstraintInterface (JObject)
  ())

(JR.registerInterfaces (quote SizeConstraintInterface) (quote (MinMaxIntConstraintInterface )))

(defun SizeConstraintInterface.jnew_0 ()
  (let ((this (make-instance 'SizeConstraintInterface)))
    (SizeConstraintInterface.jinit_0 this)
    this))

(defun SizeConstraintInterface.jinit_0 (this)
  this)
(JR.inheritStatics "SizeConstraintInterface" "MinMaxIntConstraintInterface")


(JR.classPackage "SizeConstraintInterface" "org.allbinary.logic.control.contraints.size")

