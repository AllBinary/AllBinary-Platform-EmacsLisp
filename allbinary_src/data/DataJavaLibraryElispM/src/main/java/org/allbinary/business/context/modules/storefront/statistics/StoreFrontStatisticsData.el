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

(defclass StoreFrontStatisticsData (JObject)
  ((f_NAME :initform nil)))

(defvar StoreFrontStatisticsData.jcell_instance :jnone)
(defun StoreFrontStatisticsData.jstatic_instance ()
  (when (eq StoreFrontStatisticsData.jcell_instance :jnone) (setq StoreFrontStatisticsData.jcell_instance nil) (setq StoreFrontStatisticsData.jcell_instance (StoreFrontStatisticsData.jnew_0)))
  StoreFrontStatisticsData.jcell_instance)
(defun StoreFrontStatisticsData.jset_instance (value) (setq StoreFrontStatisticsData.jcell_instance value))
(gv-define-simple-setter StoreFrontStatisticsData.jstatic_instance StoreFrontStatisticsData.jset_instance)

    
(defun StoreFrontStatisticsData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StoreFrontStatisticsData.jstatic_instance)))))

    
(defun StoreFrontStatisticsData.jnew_0 ()
  (let ((this (make-instance 'StoreFrontStatisticsData)))
    (StoreFrontStatisticsData.jinit_0 this)
    this))

(defun StoreFrontStatisticsData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "STOREFRONT_STATISTICS_NAME")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "StoreFrontStatisticsData" "org.allbinary.business.context.modules.storefront.statistics")

