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
;;;; package org.allbinary.data.tables.log

(defclass LogTableEntityInterface (JObject)
  ())

(JR.registerInterfaces (quote LogTableEntityInterface) (quote (BasicDataTableInterface )))

(defun LogTableEntityInterface.jnew_0 ()
  (let ((this (make-instance 'LogTableEntityInterface)))
    (LogTableEntityInterface.jinit_0 this)
    this))

(defun LogTableEntityInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_deleteWhere_2) (cl-defgeneric jm_deleteWhere_2 (this p1 p2)))
(cl-defmethod jm_deleteWhere_2 ((this LogTableEntityInterface) l_key l_value)
  (JR.throw (JR.newException "AbstractMethodError" "deleteWhere")))

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this LogTableEntityInterface) l_values)
  (JR.throw (JR.newException "AbstractMethodError" "insert")))
(JR.inheritStatics "LogTableEntityInterface" "BasicDataTableInterface")


(JR.classPackage "LogTableEntityInterface" "org.allbinary.data.tables.log")

