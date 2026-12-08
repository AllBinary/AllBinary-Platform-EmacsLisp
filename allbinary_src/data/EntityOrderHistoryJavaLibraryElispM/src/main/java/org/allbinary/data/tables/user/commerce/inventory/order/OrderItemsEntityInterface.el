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

(defclass OrderItemsEntityInterface (JObject)
  ())

(JR.registerInterfaces (quote OrderItemsEntityInterface) (quote (BasicDataTableInterface )))

(defun OrderItemsEntityInterface.jnew_0 ()
  (let ((this (make-instance 'OrderItemsEntityInterface)))
    (OrderItemsEntityInterface.jinit_0 this)
    this))

(defun OrderItemsEntityInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setStatus_3) (cl-defgeneric jm_setStatus_3 (this p1 p2 p3)))
(cl-defmethod jm_setStatus_3 ((this OrderItemsEntityInterface) l_orderId l_groupId l_status)
  (JR.throw (JR.newException "AbstractMethodError" "setStatus")))

    
(unless (fboundp 'jm_isEverythingShipped_1) (cl-defgeneric jm_isEverythingShipped_1 (this p1)))
(cl-defmethod jm_isEverythingShipped_1 ((this OrderItemsEntityInterface) l_orderId)
  (JR.throw (JR.newException "AbstractMethodError" "isEverythingShipped")))

    
(unless (fboundp 'jm_getBasketReview_1) (cl-defgeneric jm_getBasketReview_1 (this p1)))
(cl-defmethod jm_getBasketReview_1 ((this OrderItemsEntityInterface) l_orderId)
  (JR.throw (JR.newException "AbstractMethodError" "getBasketReview")))

    
(unless (fboundp 'jm_insert_2) (cl-defgeneric jm_insert_2 (this p1 p2)))
(cl-defmethod jm_insert_2 ((this OrderItemsEntityInterface) l_userName l_order)
  (JR.throw (JR.newException "AbstractMethodError" "insert")))

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this OrderItemsEntityInterface) l_values)
  (JR.throw (JR.newException "AbstractMethodError" "insert")))
(JR.inheritStatics "OrderItemsEntityInterface" "BasicDataTableInterface")


(JR.classPackage "OrderItemsEntityInterface" "org.allbinary.data.tables.user.commerce.inventory.order")

