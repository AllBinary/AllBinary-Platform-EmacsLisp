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
;;;; package org.allbinary.business.user.role

(defclass UserRoleFactory (JObject)
  ((f_basicUserRoleFactory :initform nil)
   (f_INSTALLER :initform nil)
   (f_ADMINISTRATOR :initform nil)
   (f_CUSTOMER :initform nil)
   (f_SUBSCRIBERCUSTOMER :initform nil)
   (f_WHOLESALECUSTOMER :initform nil)
   (f_STOREMANAGER :initform nil)
   (f_PRODUCTMANAGER :initform nil)
   (f_CUSTOMERMANAGER :initform nil)
   (f_PAYMENTMANAGER :initform nil)
   (f_ORDERMANAGER :initform nil)
   (f_WEBMANAGER :initform nil)
   (f_REVIEWER :initform nil)
   (f_SHIPPING :initform nil)
   (f_ADJUSTER :initform nil)
   (f_WORKFLOWEDITOR :initform nil)
   (f_WIZARD :initform nil)
   (f_VIEWEDITOR :initform nil)))

(defvar UserRoleFactory.jcell_instance :jnone)
(defun UserRoleFactory.jstatic_instance ()
  (when (eq UserRoleFactory.jcell_instance :jnone) (setq UserRoleFactory.jcell_instance nil) (setq UserRoleFactory.jcell_instance (UserRoleFactory.jnew_0)))
  UserRoleFactory.jcell_instance)
(defun UserRoleFactory.jset_instance (value) (setq UserRoleFactory.jcell_instance value))
(gv-define-simple-setter UserRoleFactory.jstatic_instance UserRoleFactory.jset_instance)

(defun UserRoleFactory.jnew_0 ()
  (let ((this (make-instance 'UserRoleFactory)))
    (UserRoleFactory.jinit_0 this)
    this))

(defun UserRoleFactory.jinit_0 (this)
    (setf (slot-value this 'f_basicUserRoleFactory) (BasicUserRoleFactory.jm_getInstance_0))
    (setf (slot-value this 'f_INSTALLER) (UserRoleB.jnew_2 (slot-value (JR.lexicalField this 'f_basicUserRoleFactory) 'f_INSTALLER) nil))
    (setf (slot-value this 'f_ADMINISTRATOR) (UserRoleB.jnew_2 (slot-value (JR.lexicalField this 'f_basicUserRoleFactory) 'f_ADMINISTRATOR) (AdminUserFactory.jnew_0)))
    (setf (slot-value this 'f_CUSTOMER) (UserRoleB.jnew_2 (slot-value (JR.lexicalField this 'f_basicUserRoleFactory) 'f_CUSTOMER) (UserFactory.jnew_0)))
    (setf (slot-value this 'f_SUBSCRIBERCUSTOMER) (UserRoleB.jnew_2 (slot-value (JR.lexicalField this 'f_basicUserRoleFactory) 'f_SUBSCRIBERCUSTOMER) (SubscriberUserFactory.jnew_0)))
    (setf (slot-value this 'f_WHOLESALECUSTOMER) (UserRoleB.jnew_2 (slot-value (JR.lexicalField this 'f_basicUserRoleFactory) 'f_WHOLESALECUSTOMER) (WholesaleUserFactory.jnew_0)))
    (setf (slot-value this 'f_STOREMANAGER) (UserRoleB.jnew_2 (slot-value (JR.lexicalField this 'f_basicUserRoleFactory) 'f_STOREMANAGER) (StoreAdminUserFactory.jnew_0)))
    (setf (slot-value this 'f_PRODUCTMANAGER) (UserRoleB.jnew_2 (slot-value (JR.lexicalField this 'f_basicUserRoleFactory) 'f_PRODUCTMANAGER) (ProductStoreAdminUserFactory.jnew_0)))
    (setf (slot-value this 'f_CUSTOMERMANAGER) (UserRoleB.jnew_2 (slot-value (JR.lexicalField this 'f_basicUserRoleFactory) 'f_CUSTOMERMANAGER) (CustomerStoreAdminUserFactory.jnew_0)))
    (setf (slot-value this 'f_PAYMENTMANAGER) (UserRoleB.jnew_2 (slot-value (JR.lexicalField this 'f_basicUserRoleFactory) 'f_PAYMENTMANAGER) (PaymentStoreAdminUserFactory.jnew_0)))
    (setf (slot-value this 'f_ORDERMANAGER) (UserRoleB.jnew_2 (slot-value (JR.lexicalField this 'f_basicUserRoleFactory) 'f_ORDERMANAGER) (OrderStoreAdminUserFactory.jnew_0)))
    (setf (slot-value this 'f_WEBMANAGER) (UserRoleB.jnew_2 (slot-value (JR.lexicalField this 'f_basicUserRoleFactory) 'f_WEBMANAGER) (WebStoreAdminUserFactory.jnew_0)))
    (setf (slot-value this 'f_REVIEWER) (UserRoleB.jnew_2 (slot-value (JR.lexicalField this 'f_basicUserRoleFactory) 'f_REVIEWER) (ReviewOrderStoreAdminUserFactory.jnew_0)))
    (setf (slot-value this 'f_SHIPPING) (UserRoleB.jnew_2 (slot-value (JR.lexicalField this 'f_basicUserRoleFactory) 'f_SHIPPING) (ShipOrderStoreAdminUserFactory.jnew_0)))
    (setf (slot-value this 'f_ADJUSTER) (UserRoleB.jnew_2 (slot-value (JR.lexicalField this 'f_basicUserRoleFactory) 'f_ADJUSTER) (AdjustOrderStoreAdminUserFactory.jnew_0)))
    (setf (slot-value this 'f_WORKFLOWEDITOR) (UserRoleB.jnew_2 (slot-value (JR.lexicalField this 'f_basicUserRoleFactory) 'f_WORKFLOWEDITOR) (WorkflowEditorWebStoreAdminUserFactory.jnew_0)))
    (setf (slot-value this 'f_WIZARD) (UserRoleB.jnew_2 (slot-value (JR.lexicalField this 'f_basicUserRoleFactory) 'f_WIZARD) (WizardWebStoreAdminUserFactory.jnew_0)))
    (setf (slot-value this 'f_VIEWEDITOR) (UserRoleB.jnew_2 (slot-value (JR.lexicalField this 'f_basicUserRoleFactory) 'f_VIEWEDITOR) (ViewEditorWebStoreAdminUserFactory.jnew_0)))
  this)

    
(defun UserRoleFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (UserRoleFactory.jstatic_instance)))))


(JR.classPackage "UserRoleFactory" "org.allbinary.business.user.role")

