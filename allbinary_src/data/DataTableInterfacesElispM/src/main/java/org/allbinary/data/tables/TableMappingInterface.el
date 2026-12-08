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

(defclass TableMappingInterface (JObject)
  ())

(defun TableMappingInterface.jnew_0 ()
  (let ((this (make-instance 'TableMappingInterface)))
    (TableMappingInterface.jinit_0 this)
    this))

(defun TableMappingInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this TableMappingInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getKey")))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this TableMappingInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toVector")))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this TableMappingInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toHashMap")))


(JR.classPackage "TableMappingInterface" "org.allbinary.data.tables")

