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
;;;; package org.allbinary.data.tables

(defclass BasicDataTableInterface (JObject)
  ())

(defun BasicDataTableInterface.jnew_0 ()
  (let ((this (make-instance 'BasicDataTableInterface)))
    (BasicDataTableInterface.jinit_0 this)
    this))

(defun BasicDataTableInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_createTable_0) (cl-defgeneric jm_createTable_0 (this)))
(cl-defmethod jm_createTable_0 ((this BasicDataTableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "createTable")))

    
(unless (fboundp 'jm_dropTable_0) (cl-defgeneric jm_dropTable_0 (this)))
(cl-defmethod jm_dropTable_0 ((this BasicDataTableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "dropTable")))


(JR.classPackage "BasicDataTableInterface" "org.allbinary.data.tables")

