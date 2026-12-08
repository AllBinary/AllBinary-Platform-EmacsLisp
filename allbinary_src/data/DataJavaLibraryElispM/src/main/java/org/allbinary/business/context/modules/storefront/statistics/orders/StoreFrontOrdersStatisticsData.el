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
;;;; package org.allbinary.business.context.modules.storefront.statistics.orders

(defclass StoreFrontOrdersStatisticsData (JObject)
  ((f_NAME :initform nil)))

(defvar StoreFrontOrdersStatisticsData.jcell_instance :jnone)
(defun StoreFrontOrdersStatisticsData.jstatic_instance ()
  (when (eq StoreFrontOrdersStatisticsData.jcell_instance :jnone) (setq StoreFrontOrdersStatisticsData.jcell_instance nil) (setq StoreFrontOrdersStatisticsData.jcell_instance (StoreFrontOrdersStatisticsData.jnew_0)))
  StoreFrontOrdersStatisticsData.jcell_instance)
(defun StoreFrontOrdersStatisticsData.jset_instance (value) (setq StoreFrontOrdersStatisticsData.jcell_instance value))
(gv-define-simple-setter StoreFrontOrdersStatisticsData.jstatic_instance StoreFrontOrdersStatisticsData.jset_instance)

    
(defun StoreFrontOrdersStatisticsData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StoreFrontOrdersStatisticsData.jstatic_instance)))))

    
(defun StoreFrontOrdersStatisticsData.jnew_0 ()
  (let ((this (make-instance 'StoreFrontOrdersStatisticsData)))
    (StoreFrontOrdersStatisticsData.jinit_0 this)
    this))

(defun StoreFrontOrdersStatisticsData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "STOREFRONT_ORDERS_STATISTICS_NAME")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "StoreFrontOrdersStatisticsData" "org.allbinary.business.context.modules.storefront.statistics.orders")

