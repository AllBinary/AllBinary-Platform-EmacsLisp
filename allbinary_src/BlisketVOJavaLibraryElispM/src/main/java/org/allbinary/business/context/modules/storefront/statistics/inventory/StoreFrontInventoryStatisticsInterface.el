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

(defclass StoreFrontInventoryStatisticsInterface (JObject)
  ())

(JR.registerInterfaces (quote StoreFrontInventoryStatisticsInterface) (quote (TableMappingInterface )))

(defun StoreFrontInventoryStatisticsInterface.jnew_0 ()
  (let ((this (make-instance 'StoreFrontInventoryStatisticsInterface)))
    (StoreFrontInventoryStatisticsInterface.jinit_0 this)
    this))

(defun StoreFrontInventoryStatisticsInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getNumber_0) (cl-defgeneric jm_getNumber_0 (this)))
(cl-defmethod jm_getNumber_0 ((this StoreFrontInventoryStatisticsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getNumber")))

    
(unless (fboundp 'jm_getTotal_0) (cl-defgeneric jm_getTotal_0 (this)))
(cl-defmethod jm_getTotal_0 ((this StoreFrontInventoryStatisticsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTotal")))
(JR.inheritStatics "StoreFrontInventoryStatisticsInterface" "TableMappingInterface")


(JR.classPackage "StoreFrontInventoryStatisticsInterface" "org.allbinary.business.context.modules.storefront.statistics.inventory")

