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

(defclass StoreFrontAdvertisementsStatistics (JObject)
  ())

(JR.registerInterfaces (quote StoreFrontAdvertisementsStatistics) (quote (StoreFrontAdvertisementsStatisticsInterface )))

    
(defun StoreFrontAdvertisementsStatistics.jnew_1 (l_storeFrontInterface)
  (let ((this (make-instance 'StoreFrontAdvertisementsStatistics)))
    (StoreFrontAdvertisementsStatistics.jinit_1 this l_storeFrontInterface)
    this))

(defun StoreFrontAdvertisementsStatistics.jinit_1 (this l_storeFrontInterface)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this StoreFrontAdvertisementsStatistics))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this StoreFrontAdvertisementsStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this StoreFrontAdvertisementsStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "StoreFrontAdvertisementsStatistics" "StoreFrontAdvertisementsStatisticsInterface")


(JR.classPackage "StoreFrontAdvertisementsStatistics" "org.allbinary.business.context.modules.storefront.statistics.advertisements")

