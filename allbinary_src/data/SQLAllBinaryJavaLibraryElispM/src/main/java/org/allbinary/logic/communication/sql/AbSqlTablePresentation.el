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
;;;; package org.allbinary.logic.communication.sql

(defclass AbSqlTablePresentation (AbSqlBasic)
  ())

    
(defun AbSqlTablePresentation.jnew_1 (l_databaseConnectionInfoInterface)
  (let ((this (make-instance 'AbSqlTablePresentation)))
    (AbSqlTablePresentation.jinit_1 this l_databaseConnectionInfoInterface)
    this))

(defun AbSqlTablePresentation.jinit_1 (this l_databaseConnectionInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBasic" 1 this l_databaseConnectionInfoInterface) nil)))
  this)
(JR.inheritStatics "AbSqlTablePresentation" "AbSqlBasic")


(JR.classPackage "AbSqlTablePresentation" "org.allbinary.logic.communication.sql")

