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

(defclass StoreFrontInventoryStatistics (JObject)
  ((f_totalNumberOfItems :initform 0)
   (f_totalInventorySaleValueMoney :initform nil)))

(JR.registerInterfaces (quote StoreFrontInventoryStatistics) (quote (StoreFrontInventoryStatisticsInterface )))

    
(defun StoreFrontInventoryStatistics.jnew_1 (l_storeFrontInterface)
  (let ((this (make-instance 'StoreFrontInventoryStatistics)))
    (StoreFrontInventoryStatistics.jinit_1 this l_storeFrontInterface)
    this))

(defun StoreFrontInventoryStatistics.jinit_1 (this l_storeFrontInterface)
    
    
  (let (l_inventoryEntityInterface l_itemVector l_size l_itemInterface l_numberInStock l_itemPriceMoney l_index)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_totalInventorySaleValueMoney) (Money.jnew_0))
        (setf l_inventoryEntityInterface (jm_getInventoryEntityInstance_0 (InventoryEntityFactory.jm_getInstance_0)))
        (setf l_itemVector (jm_getItems_1 l_inventoryEntityInterface l_storeFrontInterface))
        (setf l_size (jm_size_0 l_itemVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_itemInterface (jm_get_1 l_itemVector l_index))
            (setf l_numberInStock (jm_intValue_0 (JR.str (jm_getNumber_0 l_itemInterface))))
            (setf (JR.lexicalField this 'f_totalNumberOfItems) (JR.i64 (+ (JR.lexicalField this 'f_totalNumberOfItems) (JR.i64 l_numberInStock))))
            (setf l_itemPriceMoney (jm_getPrice_0 l_itemInterface))
            (jm_multiply_1 l_itemPriceMoney l_numberInStock)
            (jm_add_1 (JR.lexicalField this 'f_totalInventorySaleValueMoney) (jm_toString_0 l_itemPriceMoney)))
                (setf l_index (JR.i32 (+ l_index 1))))))))
  this)

    
(unless (fboundp 'jm_getNumber_0) (cl-defgeneric jm_getNumber_0 (this)))
(cl-defmethod jm_getNumber_0 ((this StoreFrontInventoryStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_totalNumberOfItems)))))

    
(unless (fboundp 'jm_getTotal_0) (cl-defgeneric jm_getTotal_0 (this)))
(cl-defmethod jm_getTotal_0 ((this StoreFrontInventoryStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_totalInventorySaleValueMoney)))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this StoreFrontInventoryStatistics))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (slot-value (StoreFrontInventoryStatisticsData.jm_getInstance_0) 'f_NUMBEROFITEMS) (jm_toString_0 (jm_getNumber_0 this)))
        (jm_put_2 l_hashMap (slot-value (StoreFrontInventoryStatisticsData.jm_getInstance_0) 'f_TOTALVALUE) (jm_toString_0 (jm_getTotal_0 this)))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this StoreFrontInventoryStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this StoreFrontInventoryStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "StoreFrontInventoryStatistics" "StoreFrontInventoryStatisticsInterface")


(JR.classPackage "StoreFrontInventoryStatistics" "org.allbinary.business.context.modules.storefront.statistics.inventory")

