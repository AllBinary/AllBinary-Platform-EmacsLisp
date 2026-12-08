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
;;;; package org.allbinary.business.user.modules.admin.store.customer

(defclass CustomerStoreAdminUserFactory (JObject)
  ())

(JR.registerInterfaces (quote CustomerStoreAdminUserFactory) (quote (UserFactoryInterface )))

    
(defun CustomerStoreAdminUserFactory.jnew_0 ()
  (let ((this (make-instance 'CustomerStoreAdminUserFactory)))
    (CustomerStoreAdminUserFactory.jinit_0 this)
    this))

(defun CustomerStoreAdminUserFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this CustomerStoreAdminUserFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CustomerStoreAdminUser.jnew_0)))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this CustomerStoreAdminUserFactory) l_hashMap)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CustomerStoreAdminUser.jnew_1 l_hashMap)))))
(JR.inheritStatics "CustomerStoreAdminUserFactory" "UserFactoryInterface")


(JR.classPackage "CustomerStoreAdminUserFactory" "org.allbinary.business.user.modules.admin.store.customer")

