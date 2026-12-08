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
;;;; package org.allbinary.view.event

(defclass ViewPositionEvent (AllBinaryEventObject)
  ())

    
(defun ViewPositionEvent.jnew_1 (l_anyType)
  (let ((this (make-instance 'ViewPositionEvent)))
    (ViewPositionEvent.jinit_1 this l_anyType)
    this))

(defun ViewPositionEvent.jinit_1 (this l_anyType)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_anyType) nil)))
  this)
(JR.inheritStatics "ViewPositionEvent" "AllBinaryEventObject")


(JR.classPackage "ViewPositionEvent" "org.allbinary.view.event")

