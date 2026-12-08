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
;;;; package org.allbinary.business.user.commerce.inventory.order

(defclass OrderHistoryInterface (JObject)
  ())

(defun OrderHistoryInterface.jnew_0 ()
  (let ((this (make-instance 'OrderHistoryInterface)))
    (OrderHistoryInterface.jinit_0 this)
    this))

(defun OrderHistoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setUserName_1) (cl-defgeneric jm_setUserName_1 (this p1)))
(cl-defmethod jm_setUserName_1 ((this OrderHistoryInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setUserName")))

    
(unless (fboundp 'jm_setDefaultShippingAddress_1) (cl-defgeneric jm_setDefaultShippingAddress_1 (this p1)))
(cl-defmethod jm_setDefaultShippingAddress_1 ((this OrderHistoryInterface) l_shippingAddress)
  (JR.throw (JR.newException "AbstractMethodError" "setDefaultShippingAddress")))

    
(unless (fboundp 'jm_setBillingAddress_1) (cl-defgeneric jm_setBillingAddress_1 (this p1)))
(cl-defmethod jm_setBillingAddress_1 ((this OrderHistoryInterface) l_billingAddress)
  (JR.throw (JR.newException "AbstractMethodError" "setBillingAddress")))

    
(unless (fboundp 'jm_setPaymentInfo_1) (cl-defgeneric jm_setPaymentInfo_1 (this p1)))
(cl-defmethod jm_setPaymentInfo_1 ((this OrderHistoryInterface) l_payment)
  (JR.throw (JR.newException "AbstractMethodError" "setPaymentInfo")))

    
(unless (fboundp 'jm_setShipDate_1) (cl-defgeneric jm_setShipDate_1 (this p1)))
(cl-defmethod jm_setShipDate_1 ((this OrderHistoryInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setShipDate")))

    
(unless (fboundp 'jm_setOrderDate_1) (cl-defgeneric jm_setOrderDate_1 (this p1)))
(cl-defmethod jm_setOrderDate_1 ((this OrderHistoryInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setOrderDate")))

    
(unless (fboundp 'jm_setTransDate_1) (cl-defgeneric jm_setTransDate_1 (this p1)))
(cl-defmethod jm_setTransDate_1 ((this OrderHistoryInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTransDate")))

    
(unless (fboundp 'jm_setCancelDate_1) (cl-defgeneric jm_setCancelDate_1 (this p1)))
(cl-defmethod jm_setCancelDate_1 ((this OrderHistoryInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setCancelDate")))

    
(unless (fboundp 'jm_setStatus_1) (cl-defgeneric jm_setStatus_1 (this p1)))
(cl-defmethod jm_setStatus_1 ((this OrderHistoryInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setStatus")))

    
(unless (fboundp 'jm_setSubTotal_1) (cl-defgeneric jm_setSubTotal_1 (this p1)))
(cl-defmethod jm_setSubTotal_1 ((this OrderHistoryInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setSubTotal")))

    
(unless (fboundp 'jm_setShippingCost_1) (cl-defgeneric jm_setShippingCost_1 (this p1)))
(cl-defmethod jm_setShippingCost_1 ((this OrderHistoryInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setShippingCost")))

    
(unless (fboundp 'jm_setTaxes_1) (cl-defgeneric jm_setTaxes_1 (this p1)))
(cl-defmethod jm_setTaxes_1 ((this OrderHistoryInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTaxes")))

    
(unless (fboundp 'jm_setTotal_1) (cl-defgeneric jm_setTotal_1 (this p1)))
(cl-defmethod jm_setTotal_1 ((this OrderHistoryInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTotal")))

    
(unless (fboundp 'jm_getUserName_0) (cl-defgeneric jm_getUserName_0 (this)))
(cl-defmethod jm_getUserName_0 ((this OrderHistoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getUserName")))

    
(unless (fboundp 'jm_getShippingAddress_0) (cl-defgeneric jm_getShippingAddress_0 (this)))
(cl-defmethod jm_getShippingAddress_0 ((this OrderHistoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getShippingAddress")))

    
(unless (fboundp 'jm_getBillingAddress_0) (cl-defgeneric jm_getBillingAddress_0 (this)))
(cl-defmethod jm_getBillingAddress_0 ((this OrderHistoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getBillingAddress")))

    
(unless (fboundp 'jm_getPaymentInfo_0) (cl-defgeneric jm_getPaymentInfo_0 (this)))
(cl-defmethod jm_getPaymentInfo_0 ((this OrderHistoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPaymentInfo")))

    
(unless (fboundp 'jm_getShipDate_0) (cl-defgeneric jm_getShipDate_0 (this)))
(cl-defmethod jm_getShipDate_0 ((this OrderHistoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getShipDate")))

    
(unless (fboundp 'jm_getOrderDate_0) (cl-defgeneric jm_getOrderDate_0 (this)))
(cl-defmethod jm_getOrderDate_0 ((this OrderHistoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getOrderDate")))

    
(unless (fboundp 'jm_getTransDate_0) (cl-defgeneric jm_getTransDate_0 (this)))
(cl-defmethod jm_getTransDate_0 ((this OrderHistoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTransDate")))

    
(unless (fboundp 'jm_getCancelDate_0) (cl-defgeneric jm_getCancelDate_0 (this)))
(cl-defmethod jm_getCancelDate_0 ((this OrderHistoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCancelDate")))

    
(unless (fboundp 'jm_getStatus_0) (cl-defgeneric jm_getStatus_0 (this)))
(cl-defmethod jm_getStatus_0 ((this OrderHistoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getStatus")))

    
(unless (fboundp 'jm_getSubTotal_0) (cl-defgeneric jm_getSubTotal_0 (this)))
(cl-defmethod jm_getSubTotal_0 ((this OrderHistoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSubTotal")))

    
(unless (fboundp 'jm_getShippingCost_0) (cl-defgeneric jm_getShippingCost_0 (this)))
(cl-defmethod jm_getShippingCost_0 ((this OrderHistoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getShippingCost")))

    
(unless (fboundp 'jm_getTaxes_0) (cl-defgeneric jm_getTaxes_0 (this)))
(cl-defmethod jm_getTaxes_0 ((this OrderHistoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTaxes")))

    
(unless (fboundp 'jm_getTotal_0) (cl-defgeneric jm_getTotal_0 (this)))
(cl-defmethod jm_getTotal_0 ((this OrderHistoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTotal")))

    
(unless (fboundp 'jm_getPaymentMethod_0) (cl-defgeneric jm_getPaymentMethod_0 (this)))
(cl-defmethod jm_getPaymentMethod_0 ((this OrderHistoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPaymentMethod")))


(JR.classPackage "OrderHistoryInterface" "org.allbinary.business.user.commerce.inventory.order")

