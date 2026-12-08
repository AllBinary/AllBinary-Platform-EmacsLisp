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
;;;; package org.allbinary.logic.io

(defclass AbDataOutputStream (DataOutputStream)
  ())

    
(defun AbDataOutputStream.jnew_1 (l_out)
  (let ((this (make-instance 'AbDataOutputStream)))
    (AbDataOutputStream.jinit_1 this l_out)
    this))

(defun AbDataOutputStream.jinit_1 (this l_out)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DataOutputStream" 1 this l_out) nil)))
  this)
(JR.inheritStatics "AbDataOutputStream" "DataOutputStream")


(JR.classPackage "AbDataOutputStream" "org.allbinary.logic.io")

