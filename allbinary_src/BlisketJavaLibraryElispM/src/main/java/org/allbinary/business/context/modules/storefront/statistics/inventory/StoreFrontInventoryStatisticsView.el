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

(defclass StoreFrontInventoryStatisticsView (JObject)
  ((f_storeFrontInventoryStatisticsInterface :initform nil)))

(JR.registerInterfaces (quote StoreFrontInventoryStatisticsView) (quote (DomNodeInterface )))

    
(defun StoreFrontInventoryStatisticsView.jnew_1 (l_storeFrontInventoryStatisticsInterface)
  (let ((this (make-instance 'StoreFrontInventoryStatisticsView)))
    (StoreFrontInventoryStatisticsView.jinit_1 this l_storeFrontInventoryStatisticsInterface)
    this))

(defun StoreFrontInventoryStatisticsView.jinit_1 (this l_storeFrontInventoryStatisticsInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeFrontInventoryStatisticsInterface) l_storeFrontInventoryStatisticsInterface)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this StoreFrontInventoryStatisticsView) l_document)
  (let (l_hashMap l_node)
    (cl-block jreturn
        (setf l_hashMap (jm_toHashMap_0 (JR.lexicalField this 'f_storeFrontInventoryStatisticsInterface)))
        (setf l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (slot-value (StoreFrontInventoryStatisticsData.jm_getInstance_0) 'f_NAME) l_hashMap))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "StoreFrontInventoryStatisticsView" "DomNodeInterface")


(JR.classPackage "StoreFrontInventoryStatisticsView" "org.allbinary.business.context.modules.storefront.statistics.inventory")

