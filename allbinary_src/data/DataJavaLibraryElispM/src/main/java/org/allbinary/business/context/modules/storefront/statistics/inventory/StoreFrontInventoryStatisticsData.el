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
;;;; package org.allbinary.business.context.modules.storefront.statistics.inventory

(defclass StoreFrontInventoryStatisticsData (JObject)
  ((f_NAME :initform nil)
   (f_NUMBEROFITEMS :initform nil)
   (f_TOTALVALUE :initform nil)))

(defvar StoreFrontInventoryStatisticsData.jcell_instance :jnone)
(defun StoreFrontInventoryStatisticsData.jstatic_instance ()
  (when (eq StoreFrontInventoryStatisticsData.jcell_instance :jnone) (setq StoreFrontInventoryStatisticsData.jcell_instance nil) (setq StoreFrontInventoryStatisticsData.jcell_instance (StoreFrontInventoryStatisticsData.jnew_0)))
  StoreFrontInventoryStatisticsData.jcell_instance)
(defun StoreFrontInventoryStatisticsData.jset_instance (value) (setq StoreFrontInventoryStatisticsData.jcell_instance value))
(gv-define-simple-setter StoreFrontInventoryStatisticsData.jstatic_instance StoreFrontInventoryStatisticsData.jset_instance)

    
(defun StoreFrontInventoryStatisticsData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StoreFrontInventoryStatisticsData.jstatic_instance)))))

    
(defun StoreFrontInventoryStatisticsData.jnew_0 ()
  (let ((this (make-instance 'StoreFrontInventoryStatisticsData)))
    (StoreFrontInventoryStatisticsData.jinit_0 this)
    this))

(defun StoreFrontInventoryStatisticsData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "STOREFRONT_INVENTORY_STATISTICS_NAME")
    (setf (slot-value this 'f_NUMBEROFITEMS) "STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS")
    (setf (slot-value this 'f_TOTALVALUE) "STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "StoreFrontInventoryStatisticsData" "org.allbinary.business.context.modules.storefront.statistics.inventory")

