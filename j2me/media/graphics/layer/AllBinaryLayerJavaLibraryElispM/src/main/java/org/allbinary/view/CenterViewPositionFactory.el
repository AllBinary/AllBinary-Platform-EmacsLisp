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
;;;; package org.allbinary.view

(defclass CenterViewPositionFactory (CenterStaticViewPositionFactory)
  ())

(defun CenterViewPositionFactory.jnew_0 ()
  (let ((this (make-instance 'CenterViewPositionFactory)))
    (CenterViewPositionFactory.jinit_0 this)
    this))

(defun CenterViewPositionFactory.jinit_0 (this)
  (JR.superInit "CenterStaticViewPositionFactory" 0 this)
  this)
(JR.inheritStatics "CenterViewPositionFactory" "CenterStaticViewPositionFactory")


(JR.classPackage "CenterViewPositionFactory" "org.allbinary.view")

