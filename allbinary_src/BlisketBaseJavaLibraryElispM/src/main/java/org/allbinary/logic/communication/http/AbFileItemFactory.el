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
;;;; package org.allbinary.logic.communication.http

(defclass AbFileItemFactory (DefaultFileItemFactory)
  ())

    
(defun AbFileItemFactory.jnew_0 ()
  (let ((this (make-instance 'AbFileItemFactory)))
    (AbFileItemFactory.jinit_0 this)
    this))

(defun AbFileItemFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DefaultFileItemFactory" 0 this) nil)))
  this)
(JR.inheritStatics "AbFileItemFactory" "DefaultFileItemFactory")


(JR.classPackage "AbFileItemFactory" "org.allbinary.logic.communication.http")

