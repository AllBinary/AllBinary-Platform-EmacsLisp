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
;;;; package org.allbinary.business.context.modules.storefront.statistics.advertisements

(defclass StoreFrontAdvertisementsStatisticsInterface (JObject)
  ())

(JR.registerInterfaces (quote StoreFrontAdvertisementsStatisticsInterface) (quote (TableMappingInterface )))

(defun StoreFrontAdvertisementsStatisticsInterface.jnew_0 ()
  (let ((this (make-instance 'StoreFrontAdvertisementsStatisticsInterface)))
    (StoreFrontAdvertisementsStatisticsInterface.jinit_0 this)
    this))

(defun StoreFrontAdvertisementsStatisticsInterface.jinit_0 (this)
  this)
(JR.inheritStatics "StoreFrontAdvertisementsStatisticsInterface" "TableMappingInterface")


(JR.classPackage "StoreFrontAdvertisementsStatisticsInterface" "org.allbinary.business.context.modules.storefront.statistics.advertisements")

