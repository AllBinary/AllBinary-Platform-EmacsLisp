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

(defclass StoreFrontOrdersHistoryStatistics (JObject)
  ((f_numberOfOrdersLong :initform nil)
   (f_subTotalMoney :initform nil)
   (f_shippingCostMoney :initform nil)
   (f_taxesMoney :initform nil)
   (f_totalMoney :initform nil)))

(JR.registerInterfaces (quote StoreFrontOrdersHistoryStatistics) (quote (StoreFrontOrdersHistoryStatisticsInterface )))

    
(defun StoreFrontOrdersHistoryStatistics.jnew_1 (l_storeFrontInterface)
  (let ((this (make-instance 'StoreFrontOrdersHistoryStatistics)))
    (StoreFrontOrdersHistoryStatistics.jinit_1 this l_storeFrontInterface)
    this))

(defun StoreFrontOrdersHistoryStatistics.jinit_1 (this l_storeFrontInterface)
    
    
    
    
    
  (let (l_orderHistoryEntityInterface l_orderHistoryInterfaceVector l_numberOfOrders l_orderHistoryInterface l_size l_index)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_subTotalMoney) (Money.jnew_0))
        (setf (JR.lexicalField this 'f_shippingCostMoney) (Money.jnew_0))
        (setf (JR.lexicalField this 'f_taxesMoney) (Money.jnew_0))
        (setf (JR.lexicalField this 'f_totalMoney) (Money.jnew_0))
        (setf l_orderHistoryEntityInterface (OrderHistoryEntityFactory.jm_getInstance_0))
        (setf l_orderHistoryInterfaceVector (jm_getStoreOrders_1 l_orderHistoryEntityInterface l_storeFrontInterface))
        (setf l_numberOfOrders 0)
        (setf l_orderHistoryInterface nil)
        (setf l_size (jm_size_0 l_orderHistoryInterfaceVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_orderHistoryInterface (jm_get_1 l_orderHistoryInterfaceVector l_index))
            (setf l_numberOfOrders (JR.i64 (+ l_numberOfOrders 1)))
            (jm_add_1 (JR.lexicalField this 'f_subTotalMoney) (jm_getSubTotal_0 l_orderHistoryInterface))
            (jm_add_1 (JR.lexicalField this 'f_shippingCostMoney) (jm_getShippingCost_0 l_orderHistoryInterface))
            (jm_add_1 (JR.lexicalField this 'f_taxesMoney) (jm_getTaxes_0 l_orderHistoryInterface))
            (jm_add_1 (JR.lexicalField this 'f_totalMoney) (jm_getTotal_0 l_orderHistoryInterface)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (JR.lexicalField this 'f_numberOfOrdersLong) l_numberOfOrders)))
  this)

    
(unless (fboundp 'jm_getNumberOfOrders_0) (cl-defgeneric jm_getNumberOfOrders_0 (this)))
(cl-defmethod jm_getNumberOfOrders_0 ((this StoreFrontOrdersHistoryStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_numberOfOrdersLong)))))

    
(unless (fboundp 'jm_getSubTotal_0) (cl-defgeneric jm_getSubTotal_0 (this)))
(cl-defmethod jm_getSubTotal_0 ((this StoreFrontOrdersHistoryStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_subTotalMoney)))))

    
(unless (fboundp 'jm_getShippingCost_0) (cl-defgeneric jm_getShippingCost_0 (this)))
(cl-defmethod jm_getShippingCost_0 ((this StoreFrontOrdersHistoryStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_shippingCostMoney)))))

    
(unless (fboundp 'jm_getTaxes_0) (cl-defgeneric jm_getTaxes_0 (this)))
(cl-defmethod jm_getTaxes_0 ((this StoreFrontOrdersHistoryStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_taxesMoney)))))

    
(unless (fboundp 'jm_getTotal_0) (cl-defgeneric jm_getTotal_0 (this)))
(cl-defmethod jm_getTotal_0 ((this StoreFrontOrdersHistoryStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_totalMoney)))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this StoreFrontOrdersHistoryStatistics))
  (let (l_hashMap l_storeFrontOrdersHistoryStatisticsData)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_storeFrontOrdersHistoryStatisticsData (StoreFrontOrdersHistoryStatisticsData.jm_getInstance_0))
        (jm_put_2 l_hashMap (slot-value l_storeFrontOrdersHistoryStatisticsData 'f_NUMBEROFORDERS) (jm_toString_0 (jm_getNumberOfOrders_0 this)))
        (jm_put_2 l_hashMap (slot-value l_storeFrontOrdersHistoryStatisticsData 'f_SUBTOTAL) (jm_toString_0 (jm_getSubTotal_0 this)))
        (jm_put_2 l_hashMap (slot-value l_storeFrontOrdersHistoryStatisticsData 'f_SHIPPINGCOST) (jm_toString_0 (jm_getShippingCost_0 this)))
        (jm_put_2 l_hashMap (slot-value l_storeFrontOrdersHistoryStatisticsData 'f_TAXES) (jm_toString_0 (jm_getTaxes_0 this)))
        (jm_put_2 l_hashMap (slot-value l_storeFrontOrdersHistoryStatisticsData 'f_TOTAL) (jm_toString_0 (jm_getTotal_0 this)))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this StoreFrontOrdersHistoryStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this StoreFrontOrdersHistoryStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "StoreFrontOrdersHistoryStatistics" "StoreFrontOrdersHistoryStatisticsInterface")


(JR.classPackage "StoreFrontOrdersHistoryStatistics" "org.allbinary.business.context.modules.storefront.statistics.orders.history")

