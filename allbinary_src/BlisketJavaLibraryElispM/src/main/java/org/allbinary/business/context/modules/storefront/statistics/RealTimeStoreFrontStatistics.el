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
;;;; package org.allbinary.business.context.modules.storefront.statistics

(defclass RealTimeStoreFrontStatistics (JObject)
  ((f_storeFrontAdvertisementsStatisticsInterface :initform nil)
   (f_storeFrontUsersStatisticsInterface :initform nil)
   (f_storeFrontInventoryStatisticsInterface :initform nil)
   (f_storeFrontOrderHistoryStatisticsInterface :initform nil)))

(JR.registerInterfaces (quote RealTimeStoreFrontStatistics) (quote (StoreFrontStatisticsInterface )))

    
(defun RealTimeStoreFrontStatistics.jnew_1 (l_storeFrontInterface)
  (let ((this (make-instance 'RealTimeStoreFrontStatistics)))
    (RealTimeStoreFrontStatistics.jinit_1 this l_storeFrontInterface)
    this))

(defun RealTimeStoreFrontStatistics.jinit_1 (this l_storeFrontInterface)
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeFrontAdvertisementsStatisticsInterface) (StoreFrontAdvertisementsStatistics.jnew_1 l_storeFrontInterface))
        (setf (JR.lexicalField this 'f_storeFrontUsersStatisticsInterface) (StoreFrontUsersStatistics.jnew_1 l_storeFrontInterface))
        (setf (JR.lexicalField this 'f_storeFrontInventoryStatisticsInterface) (StoreFrontInventoryStatistics.jnew_1 l_storeFrontInterface))
        (setf (JR.lexicalField this 'f_storeFrontOrderHistoryStatisticsInterface) (StoreFrontOrdersHistoryStatistics.jnew_1 l_storeFrontInterface))))
  this)

    
(unless (fboundp 'jm_getAdvertisements_0) (cl-defgeneric jm_getAdvertisements_0 (this)))
(cl-defmethod jm_getAdvertisements_0 ((this RealTimeStoreFrontStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_storeFrontAdvertisementsStatisticsInterface)))))

    
(unless (fboundp 'jm_getUsers_0) (cl-defgeneric jm_getUsers_0 (this)))
(cl-defmethod jm_getUsers_0 ((this RealTimeStoreFrontStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_storeFrontUsersStatisticsInterface)))))

    
(unless (fboundp 'jm_getInventory_0) (cl-defgeneric jm_getInventory_0 (this)))
(cl-defmethod jm_getInventory_0 ((this RealTimeStoreFrontStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_storeFrontInventoryStatisticsInterface)))))

    
(unless (fboundp 'jm_getOrders_0) (cl-defgeneric jm_getOrders_0 (this)))
(cl-defmethod jm_getOrders_0 ((this RealTimeStoreFrontStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_storeFrontOrderHistoryStatisticsInterface)))))
(JR.inheritStatics "RealTimeStoreFrontStatistics" "StoreFrontStatisticsInterface")


(JR.classPackage "RealTimeStoreFrontStatistics" "org.allbinary.business.context.modules.storefront.statistics")

