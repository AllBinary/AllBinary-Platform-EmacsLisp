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
;;;; package org.allbinary.business.user.modules.admin.store.order.review

(defclass ReviewOrderStoreAdminUserFactory (JObject)
  ())

(JR.registerInterfaces (quote ReviewOrderStoreAdminUserFactory) (quote (UserFactoryInterface )))

    
(defun ReviewOrderStoreAdminUserFactory.jnew_0 ()
  (let ((this (make-instance 'ReviewOrderStoreAdminUserFactory)))
    (ReviewOrderStoreAdminUserFactory.jinit_0 this)
    this))

(defun ReviewOrderStoreAdminUserFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this ReviewOrderStoreAdminUserFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ReviewOrderStoreAdminUser.jnew_0)))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this ReviewOrderStoreAdminUserFactory) l_hashMap)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ReviewOrderStoreAdminUser.jnew_1 l_hashMap)))))
(JR.inheritStatics "ReviewOrderStoreAdminUserFactory" "UserFactoryInterface")


(JR.classPackage "ReviewOrderStoreAdminUserFactory" "org.allbinary.business.user.modules.admin.store.order.review")

