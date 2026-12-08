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
;;;; package org.allbinary.business.user.modules.admin.store.order

(defclass OrderStoreAdminUserFactory (JObject)
  ())

(JR.registerInterfaces (quote OrderStoreAdminUserFactory) (quote (UserFactoryInterface )))

    
(defun OrderStoreAdminUserFactory.jnew_0 ()
  (let ((this (make-instance 'OrderStoreAdminUserFactory)))
    (OrderStoreAdminUserFactory.jinit_0 this)
    this))

(defun OrderStoreAdminUserFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this OrderStoreAdminUserFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OrderStoreAdminUser.jnew_0)))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this OrderStoreAdminUserFactory) l_hashMap)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OrderStoreAdminUser.jnew_1 l_hashMap)))))
(JR.inheritStatics "OrderStoreAdminUserFactory" "UserFactoryInterface")


(JR.classPackage "OrderStoreAdminUserFactory" "org.allbinary.business.user.modules.admin.store.order")

