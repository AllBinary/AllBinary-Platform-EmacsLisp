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

(defclass StoreFrontOrdersHistoryStatisticsData (JObject)
  ((f_NAME :initform nil)
   (f_NUMBEROFORDERS :initform nil)
   (f_SUBTOTAL :initform nil)
   (f_SHIPPINGCOST :initform nil)
   (f_TAXES :initform nil)
   (f_TOTAL :initform nil)))

(defvar StoreFrontOrdersHistoryStatisticsData.jcell_instance :jnone)
(defun StoreFrontOrdersHistoryStatisticsData.jstatic_instance ()
  (when (eq StoreFrontOrdersHistoryStatisticsData.jcell_instance :jnone) (setq StoreFrontOrdersHistoryStatisticsData.jcell_instance nil) (setq StoreFrontOrdersHistoryStatisticsData.jcell_instance (StoreFrontOrdersHistoryStatisticsData.jnew_0)))
  StoreFrontOrdersHistoryStatisticsData.jcell_instance)
(defun StoreFrontOrdersHistoryStatisticsData.jset_instance (value) (setq StoreFrontOrdersHistoryStatisticsData.jcell_instance value))
(gv-define-simple-setter StoreFrontOrdersHistoryStatisticsData.jstatic_instance StoreFrontOrdersHistoryStatisticsData.jset_instance)

    
(defun StoreFrontOrdersHistoryStatisticsData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StoreFrontOrdersHistoryStatisticsData.jstatic_instance)))))

    
(defun StoreFrontOrdersHistoryStatisticsData.jnew_0 ()
  (let ((this (make-instance 'StoreFrontOrdersHistoryStatisticsData)))
    (StoreFrontOrdersHistoryStatisticsData.jinit_0 this)
    this))

(defun StoreFrontOrdersHistoryStatisticsData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME")
    (setf (slot-value this 'f_NUMBEROFORDERS) "STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS")
    (setf (slot-value this 'f_SUBTOTAL) "STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL")
    (setf (slot-value this 'f_SHIPPINGCOST) "STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST")
    (setf (slot-value this 'f_TAXES) "STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES")
    (setf (slot-value this 'f_TOTAL) "STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "StoreFrontOrdersHistoryStatisticsData" "org.allbinary.business.context.modules.storefront.statistics.orders.history")

