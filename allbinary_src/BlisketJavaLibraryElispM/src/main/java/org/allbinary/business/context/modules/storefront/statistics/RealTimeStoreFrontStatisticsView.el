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

(defclass RealTimeStoreFrontStatisticsView (JObject)
  ((f_storeFrontStatisticsInterface :initform nil)
   (f_userRole :initform nil)))

(JR.registerInterfaces (quote RealTimeStoreFrontStatisticsView) (quote (DomNodeInterface )))

    
(defun RealTimeStoreFrontStatisticsView.jnew_2 (l_storeFrontStatisticsInterface l_userRole)
  (let ((this (make-instance 'RealTimeStoreFrontStatisticsView)))
    (RealTimeStoreFrontStatisticsView.jinit_2 this l_storeFrontStatisticsInterface l_userRole)
    this))

(defun RealTimeStoreFrontStatisticsView.jinit_2 (this l_storeFrontStatisticsInterface l_userRole)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeFrontStatisticsInterface) l_storeFrontStatisticsInterface)
        (setf (JR.lexicalField this 'f_userRole) l_userRole)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this RealTimeStoreFrontStatisticsView) l_document)
  (let (l_node l_storeFrontAdvertisementsStatisticsInterface l_storeFrontAdvertisementsStatisticsDomNodeInterface l_storeFrontInventoryStatisticsInterface l_storeFrontInventoryStatisticsDomNodeInterface l_storeFrontOrdersHistoryStatisticsInterface l_storeFrontOrdersHistoryStatisticsDomNodeInterface l_storeFrontUsersStatisticsInterface l_storeFrontUsersStatisticsDomNodeInterface)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document (slot-value (StoreFrontStatisticsData.jm_getInstance_0) 'f_NAME)))
        (setf l_storeFrontAdvertisementsStatisticsInterface (jm_getAdvertisements_0 (JR.lexicalField this 'f_storeFrontStatisticsInterface)))
        (setf l_storeFrontAdvertisementsStatisticsDomNodeInterface (StoreFrontAdvertisementsStatisticsView.jnew_1 l_storeFrontAdvertisementsStatisticsInterface))
        (jm_appendChild_1 l_node (jm_toXmlNode_1 l_storeFrontAdvertisementsStatisticsDomNodeInterface l_document))
        (setf l_storeFrontInventoryStatisticsInterface (jm_getInventory_0 (JR.lexicalField this 'f_storeFrontStatisticsInterface)))
        (setf l_storeFrontInventoryStatisticsDomNodeInterface (StoreFrontInventoryStatisticsView.jnew_1 l_storeFrontInventoryStatisticsInterface))
        (jm_appendChild_1 l_node (jm_toXmlNode_1 l_storeFrontInventoryStatisticsDomNodeInterface l_document))
        (setf l_storeFrontOrdersHistoryStatisticsInterface (jm_getOrders_0 (JR.lexicalField this 'f_storeFrontStatisticsInterface)))
        (setf l_storeFrontOrdersHistoryStatisticsDomNodeInterface (StoreFrontOrdersHistoryStatisticsView.jnew_1 l_storeFrontOrdersHistoryStatisticsInterface))
        (jm_appendChild_1 l_node (jm_toXmlNode_1 l_storeFrontOrdersHistoryStatisticsDomNodeInterface l_document))
        (if (eq (JR.lexicalField this 'f_userRole) (slot-value (UserRoleFactory.jm_getInstance_0) 'f_ADMINISTRATOR))
            (progn
            (setf l_storeFrontUsersStatisticsInterface (jm_getUsers_0 (JR.lexicalField this 'f_storeFrontStatisticsInterface)))
            (setf l_storeFrontUsersStatisticsDomNodeInterface (StoreFrontUsersStatisticsView.jnew_1 l_storeFrontUsersStatisticsInterface))
            (jm_appendChild_1 l_node (jm_toXmlNode_1 l_storeFrontUsersStatisticsDomNodeInterface l_document))))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "RealTimeStoreFrontStatisticsView" "DomNodeInterface")


(JR.classPackage "RealTimeStoreFrontStatisticsView" "org.allbinary.business.context.modules.storefront.statistics")

