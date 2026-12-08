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

(defclass StoreFrontAdvertisementsStatisticsData (JObject)
  ((f_NAME :initform nil)))

(defvar StoreFrontAdvertisementsStatisticsData.jcell_instance :jnone)
(defun StoreFrontAdvertisementsStatisticsData.jstatic_instance ()
  (when (eq StoreFrontAdvertisementsStatisticsData.jcell_instance :jnone) (setq StoreFrontAdvertisementsStatisticsData.jcell_instance nil) (setq StoreFrontAdvertisementsStatisticsData.jcell_instance (StoreFrontAdvertisementsStatisticsData.jnew_0)))
  StoreFrontAdvertisementsStatisticsData.jcell_instance)
(defun StoreFrontAdvertisementsStatisticsData.jset_instance (value) (setq StoreFrontAdvertisementsStatisticsData.jcell_instance value))
(gv-define-simple-setter StoreFrontAdvertisementsStatisticsData.jstatic_instance StoreFrontAdvertisementsStatisticsData.jset_instance)

    
(defun StoreFrontAdvertisementsStatisticsData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StoreFrontAdvertisementsStatisticsData.jstatic_instance)))))

    
(defun StoreFrontAdvertisementsStatisticsData.jnew_0 ()
  (let ((this (make-instance 'StoreFrontAdvertisementsStatisticsData)))
    (StoreFrontAdvertisementsStatisticsData.jinit_0 this)
    this))

(defun StoreFrontAdvertisementsStatisticsData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "STOREFRONT_ADVERTISEMENTS_STATISTICS_NAME")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "StoreFrontAdvertisementsStatisticsData" "org.allbinary.business.context.modules.storefront.statistics.advertisements")

