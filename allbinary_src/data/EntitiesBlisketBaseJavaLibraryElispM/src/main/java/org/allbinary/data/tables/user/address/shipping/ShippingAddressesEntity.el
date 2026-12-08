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
;;;; package org.allbinary.data.tables.user.address.shipping

(defclass ShippingAddressesEntity (StreetAddressesEntity)
  ((f_TABLENAME :initform nil)))

    
(defun ShippingAddressesEntity.jnew_1 (l_userName)
  (let ((this (make-instance 'ShippingAddressesEntity)))
    (ShippingAddressesEntity.jinit_1 this l_userName)
    this))

(defun ShippingAddressesEntity.jinit_1 (this l_userName)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "StreetAddressesEntity" 1 this l_userName)
    (setf (slot-value this 'f_TABLENAME) "shipping") nil)
        (jm_setTableName_1 this (JR.lexicalField this 'f_TABLENAME))))
  this)
(JR.inheritStatics "ShippingAddressesEntity" "StreetAddressesEntity")


(JR.classPackage "ShippingAddressesEntity" "org.allbinary.data.tables.user.address.shipping")

