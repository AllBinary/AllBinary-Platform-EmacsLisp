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
;;;; package org.allbinary.data.tables.context.module.storefronts

(defclass StoreFrontsEntityInterface (JObject)
  ())

(JR.registerInterfaces (quote StoreFrontsEntityInterface) (quote (BasicDataTableInterface )))

(defun StoreFrontsEntityInterface.jnew_0 ()
  (let ((this (make-instance 'StoreFrontsEntityInterface)))
    (StoreFrontsEntityInterface.jinit_0 this)
    this))

(defun StoreFrontsEntityInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getStoreFrontInterface_1) (cl-defgeneric jm_getStoreFrontInterface_1 (this p1)))
(cl-defmethod jm_getStoreFrontInterface_1 ((this StoreFrontsEntityInterface) l_name)
  (JR.throw (JR.newException "AbstractMethodError" "getStoreFrontInterface")))

    
(unless (fboundp 'jm_getStoreFrontNames_0) (cl-defgeneric jm_getStoreFrontNames_0 (this)))
(cl-defmethod jm_getStoreFrontNames_0 ((this StoreFrontsEntityInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getStoreFrontNames")))

    
(unless (fboundp 'jm_delete_1) (cl-defgeneric jm_delete_1 (this p1)))
(cl-defmethod jm_delete_1 ((this StoreFrontsEntityInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "delete")))

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this StoreFrontsEntityInterface) l_values)
  (JR.throw (JR.newException "AbstractMethodError" "insert")))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this StoreFrontsEntityInterface) l_updatedValues)
  (JR.throw (JR.newException "AbstractMethodError" "update")))
(JR.inheritStatics "StoreFrontsEntityInterface" "BasicDataTableInterface")


(JR.classPackage "StoreFrontsEntityInterface" "org.allbinary.data.tables.context.module.storefronts")

