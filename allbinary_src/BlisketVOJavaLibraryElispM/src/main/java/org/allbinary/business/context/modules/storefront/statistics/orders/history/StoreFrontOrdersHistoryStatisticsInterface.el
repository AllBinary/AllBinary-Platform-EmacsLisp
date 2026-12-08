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
;;;; package org.allbinary.business.context.modules.storefront.statistics.orders.history

(defclass StoreFrontOrdersHistoryStatisticsInterface (JObject)
  ())

(JR.registerInterfaces (quote StoreFrontOrdersHistoryStatisticsInterface) (quote (TableMappingInterface )))

(defun StoreFrontOrdersHistoryStatisticsInterface.jnew_0 ()
  (let ((this (make-instance 'StoreFrontOrdersHistoryStatisticsInterface)))
    (StoreFrontOrdersHistoryStatisticsInterface.jinit_0 this)
    this))

(defun StoreFrontOrdersHistoryStatisticsInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getNumberOfOrders_0) (cl-defgeneric jm_getNumberOfOrders_0 (this)))
(cl-defmethod jm_getNumberOfOrders_0 ((this StoreFrontOrdersHistoryStatisticsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getNumberOfOrders")))

    
(unless (fboundp 'jm_getSubTotal_0) (cl-defgeneric jm_getSubTotal_0 (this)))
(cl-defmethod jm_getSubTotal_0 ((this StoreFrontOrdersHistoryStatisticsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSubTotal")))

    
(unless (fboundp 'jm_getShippingCost_0) (cl-defgeneric jm_getShippingCost_0 (this)))
(cl-defmethod jm_getShippingCost_0 ((this StoreFrontOrdersHistoryStatisticsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getShippingCost")))

    
(unless (fboundp 'jm_getTaxes_0) (cl-defgeneric jm_getTaxes_0 (this)))
(cl-defmethod jm_getTaxes_0 ((this StoreFrontOrdersHistoryStatisticsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTaxes")))

    
(unless (fboundp 'jm_getTotal_0) (cl-defgeneric jm_getTotal_0 (this)))
(cl-defmethod jm_getTotal_0 ((this StoreFrontOrdersHistoryStatisticsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTotal")))
(JR.inheritStatics "StoreFrontOrdersHistoryStatisticsInterface" "TableMappingInterface")


(JR.classPackage "StoreFrontOrdersHistoryStatisticsInterface" "org.allbinary.business.context.modules.storefront.statistics.orders.history")

