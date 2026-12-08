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
;;;; package org.allbinary.data.tables.user.commerce.inventory.item

(defclass InventoryEntityInterface (JObject)
  ())

(JR.registerInterfaces (quote InventoryEntityInterface) (quote (BasicDataTableInterface )))

(defun InventoryEntityInterface.jnew_0 ()
  (let ((this (make-instance 'InventoryEntityInterface)))
    (InventoryEntityInterface.jinit_0 this)
    this))

(defun InventoryEntityInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getItem_1) (cl-defgeneric jm_getItem_1 (this p1)))
(cl-defmethod jm_getItem_1 ((this InventoryEntityInterface) l_id)
  (JR.throw (JR.newException "AbstractMethodError" "getItem")))

    
(unless (fboundp 'jm_getItems_1) (cl-defgeneric jm_getItems_1 (this p1)))
(cl-defmethod jm_getItems_1 ((this InventoryEntityInterface) l_storeFrontInterface)
  (JR.throw (JR.newException "AbstractMethodError" "getItems")))

    
(unless (fboundp 'jm_getWeight_1) (cl-defgeneric jm_getWeight_1 (this p1)))
(cl-defmethod jm_getWeight_1 ((this InventoryEntityInterface) l_id)
  (JR.throw (JR.newException "AbstractMethodError" "getWeight")))

    
(unless (fboundp 'jm_deleteWhere_2) (cl-defgeneric jm_deleteWhere_2 (this p1 p2)))
(cl-defmethod jm_deleteWhere_2 ((this InventoryEntityInterface) l_key l_value)
  (JR.throw (JR.newException "AbstractMethodError" "deleteWhere")))

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this InventoryEntityInterface) l_values)
  (JR.throw (JR.newException "AbstractMethodError" "insert")))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this InventoryEntityInterface) l_updatedValues)
  (JR.throw (JR.newException "AbstractMethodError" "update")))
(JR.inheritStatics "InventoryEntityInterface" "BasicDataTableInterface")


(JR.classPackage "InventoryEntityInterface" "org.allbinary.data.tables.user.commerce.inventory.item")

