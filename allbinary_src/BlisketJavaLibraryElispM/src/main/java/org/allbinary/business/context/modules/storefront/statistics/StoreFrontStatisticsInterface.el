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

(defclass StoreFrontStatisticsInterface (JObject)
  ())

(defun StoreFrontStatisticsInterface.jnew_0 ()
  (let ((this (make-instance 'StoreFrontStatisticsInterface)))
    (StoreFrontStatisticsInterface.jinit_0 this)
    this))

(defun StoreFrontStatisticsInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getAdvertisements_0) (cl-defgeneric jm_getAdvertisements_0 (this)))
(cl-defmethod jm_getAdvertisements_0 ((this StoreFrontStatisticsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getAdvertisements")))

    
(unless (fboundp 'jm_getUsers_0) (cl-defgeneric jm_getUsers_0 (this)))
(cl-defmethod jm_getUsers_0 ((this StoreFrontStatisticsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getUsers")))

    
(unless (fboundp 'jm_getInventory_0) (cl-defgeneric jm_getInventory_0 (this)))
(cl-defmethod jm_getInventory_0 ((this StoreFrontStatisticsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getInventory")))

    
(unless (fboundp 'jm_getOrders_0) (cl-defgeneric jm_getOrders_0 (this)))
(cl-defmethod jm_getOrders_0 ((this StoreFrontStatisticsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getOrders")))


(JR.classPackage "StoreFrontStatisticsInterface" "org.allbinary.business.context.modules.storefront.statistics")

