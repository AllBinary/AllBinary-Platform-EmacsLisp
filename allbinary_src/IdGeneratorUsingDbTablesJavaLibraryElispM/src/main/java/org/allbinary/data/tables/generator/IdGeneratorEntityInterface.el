;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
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
;;;; package org.allbinary.data.tables.generator

(defclass IdGeneratorEntityInterface (JObject)
  ())

(JR.registerInterfaces (quote IdGeneratorEntityInterface) (quote (BasicDataTableInterface )))

(defun IdGeneratorEntityInterface.jnew_0 ()
  (let ((this (make-instance 'IdGeneratorEntityInterface)))
    (IdGeneratorEntityInterface.jinit_0 this)
    this))

(defun IdGeneratorEntityInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this IdGeneratorEntityInterface) l_name)
  (JR.throw (JR.newException "AbstractMethodError" "get")))

    
(unless (fboundp 'jm_deleteWhere_2) (cl-defgeneric jm_deleteWhere_2 (this p1 p2)))
(cl-defmethod jm_deleteWhere_2 ((this IdGeneratorEntityInterface) l_key l_value)
  (JR.throw (JR.newException "AbstractMethodError" "deleteWhere")))

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this IdGeneratorEntityInterface) l_values)
  (JR.throw (JR.newException "AbstractMethodError" "insert")))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this IdGeneratorEntityInterface) l_updatedValues)
  (JR.throw (JR.newException "AbstractMethodError" "update")))
(JR.inheritStatics "IdGeneratorEntityInterface" "BasicDataTableInterface")


(JR.classPackage "IdGeneratorEntityInterface" "org.allbinary.data.tables.generator")

