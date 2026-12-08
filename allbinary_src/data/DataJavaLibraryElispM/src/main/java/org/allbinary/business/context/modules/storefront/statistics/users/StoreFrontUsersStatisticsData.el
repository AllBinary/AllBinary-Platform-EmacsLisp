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
;;;; package org.allbinary.business.context.modules.storefront.statistics.users

(defclass StoreFrontUsersStatisticsData (JObject)
  ((f_NAME :initform nil)
   (f_NUMBEROFUSERS :initform nil)))

(defvar StoreFrontUsersStatisticsData.jcell_instance :jnone)
(defun StoreFrontUsersStatisticsData.jstatic_instance ()
  (when (eq StoreFrontUsersStatisticsData.jcell_instance :jnone) (setq StoreFrontUsersStatisticsData.jcell_instance nil) (setq StoreFrontUsersStatisticsData.jcell_instance (StoreFrontUsersStatisticsData.jnew_0)))
  StoreFrontUsersStatisticsData.jcell_instance)
(defun StoreFrontUsersStatisticsData.jset_instance (value) (setq StoreFrontUsersStatisticsData.jcell_instance value))
(gv-define-simple-setter StoreFrontUsersStatisticsData.jstatic_instance StoreFrontUsersStatisticsData.jset_instance)

    
(defun StoreFrontUsersStatisticsData.jnew_0 ()
  (let ((this (make-instance 'StoreFrontUsersStatisticsData)))
    (StoreFrontUsersStatisticsData.jinit_0 this)
    this))

(defun StoreFrontUsersStatisticsData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "STOREFRONT_USERS_STATISTICS_NAME")
    (setf (slot-value this 'f_NUMBEROFUSERS) "STOREFRONT_USERS_STATISTICS_NUMBER_OF_USERS")
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun StoreFrontUsersStatisticsData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StoreFrontUsersStatisticsData.jstatic_instance)))))


(JR.classPackage "StoreFrontUsersStatisticsData" "org.allbinary.business.context.modules.storefront.statistics.users")

