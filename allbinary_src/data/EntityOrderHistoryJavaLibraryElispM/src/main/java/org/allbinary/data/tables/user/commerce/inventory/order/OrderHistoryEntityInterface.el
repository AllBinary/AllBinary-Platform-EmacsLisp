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
;;;; package org.allbinary.data.tables.user.commerce.inventory.order

(defclass OrderHistoryEntityInterface (JObject)
  ())

(JR.registerInterfaces (quote OrderHistoryEntityInterface) (quote (BasicDataTableInterface )))

(defun OrderHistoryEntityInterface.jnew_0 ()
  (let ((this (make-instance 'OrderHistoryEntityInterface)))
    (OrderHistoryEntityInterface.jinit_0 this)
    this))

(defun OrderHistoryEntityInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_insert_2) (cl-defgeneric jm_insert_2 (this p1 p2)))
(cl-defmethod jm_insert_2 ((this OrderHistoryEntityInterface) l_userName l_order)
  (JR.throw (JR.newException "AbstractMethodError" "insert")))

    
(unless (fboundp 'jm_setStatus_2) (cl-defgeneric jm_setStatus_2 (this p1 p2)))
(cl-defmethod jm_setStatus_2 ((this OrderHistoryEntityInterface) l_orderId l_status)
  (JR.throw (JR.newException "AbstractMethodError" "setStatus")))

    
(unless (fboundp 'jm_setPaymentMethod_2) (cl-defgeneric jm_setPaymentMethod_2 (this p1 p2)))
(cl-defmethod jm_setPaymentMethod_2 ((this OrderHistoryEntityInterface) l_orderId l_status)
  (JR.throw (JR.newException "AbstractMethodError" "setPaymentMethod")))

    
(unless (fboundp 'jm_getStoreOrders_1) (cl-defgeneric jm_getStoreOrders_1 (this p1)))
(cl-defmethod jm_getStoreOrders_1 ((this OrderHistoryEntityInterface) l_storeFrontInterface)
  (JR.throw (JR.newException "AbstractMethodError" "getStoreOrders")))

    
(unless (fboundp 'jm_getOrders_1) (cl-defgeneric jm_getOrders_1 (this p1)))
(cl-defmethod jm_getOrders_1 ((this OrderHistoryEntityInterface) l_userName)
  (JR.throw (JR.newException "AbstractMethodError" "getOrders")))

    
(unless (fboundp 'jm_getOrders_3) (cl-defgeneric jm_getOrders_3 (this p1 p2 p3)))
(cl-defmethod jm_getOrders_3 ((this OrderHistoryEntityInterface) l_status l_fromDate l_toDate)
  (JR.throw (JR.newException "AbstractMethodError" "getOrders")))

    
(unless (fboundp 'jm_getOrder_1) (cl-defgeneric jm_getOrder_1 (this p1)))
(cl-defmethod jm_getOrder_1 ((this OrderHistoryEntityInterface) l_id)
  (JR.throw (JR.newException "AbstractMethodError" "getOrder")))

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this OrderHistoryEntityInterface) l_whereHashMap l_orderHashMap)
  (JR.throw (JR.newException "AbstractMethodError" "update")))
(JR.inheritStatics "OrderHistoryEntityInterface" "BasicDataTableInterface")


(JR.classPackage "OrderHistoryEntityInterface" "org.allbinary.data.tables.user.commerce.inventory.order")

