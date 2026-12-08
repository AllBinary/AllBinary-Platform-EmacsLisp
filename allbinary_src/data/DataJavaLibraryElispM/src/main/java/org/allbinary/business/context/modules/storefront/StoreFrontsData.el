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
;;;; package org.allbinary.business.context.modules.storefront

(defclass StoreFrontsData (JObject)
  ((f_TYPE :initform nil)
   (f_RETAIL :initform nil)
   (f_SUBSCRIPTION :initform nil)
   (f_AUCTION :initform nil)
   (f_NEWS :initform nil)
   (f_BLOG :initform nil)
   (f_FORUM :initform nil)))

(defvar StoreFrontsData.jcell_instance :jnone)
(defun StoreFrontsData.jstatic_instance ()
  (when (eq StoreFrontsData.jcell_instance :jnone) (setq StoreFrontsData.jcell_instance nil) (setq StoreFrontsData.jcell_instance (StoreFrontsData.jnew_0)))
  StoreFrontsData.jcell_instance)
(defun StoreFrontsData.jset_instance (value) (setq StoreFrontsData.jcell_instance value))
(gv-define-simple-setter StoreFrontsData.jstatic_instance StoreFrontsData.jset_instance)

(defun StoreFrontsData.jnew_0 ()
  (let ((this (make-instance 'StoreFrontsData)))
    (StoreFrontsData.jinit_0 this)
    this))

(defun StoreFrontsData.jinit_0 (this)
    (setf (slot-value this 'f_TYPE) "STOREFRONTS_TYPE")
    (setf (slot-value this 'f_RETAIL) "STOREFRONTS_RETAIL")
    (setf (slot-value this 'f_SUBSCRIPTION) "STOREFRONTS_SUBSCRIPTION")
    (setf (slot-value this 'f_AUCTION) "STOREFRONTS_AUCTION")
    (setf (slot-value this 'f_NEWS) "STOREFRONTS_NEWS")
    (setf (slot-value this 'f_BLOG) "STOREFRONTS_BLOG")
    (setf (slot-value this 'f_FORUM) "STOREFRONTS_FORUM")
  this)

    
(defun StoreFrontsData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StoreFrontsData.jstatic_instance)))))


(JR.classPackage "StoreFrontsData" "org.allbinary.business.context.modules.storefront")

