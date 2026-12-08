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
;;;; package org.allbinary.data.tables.user.address

(defclass StreetAddressesEntityInterface (JObject)
  ())

(JR.registerInterfaces (quote StreetAddressesEntityInterface) (quote (BasicDataTableInterface )))

(defun StreetAddressesEntityInterface.jnew_0 ()
  (let ((this (make-instance 'StreetAddressesEntityInterface)))
    (StreetAddressesEntityInterface.jinit_0 this)
    this))

(defun StreetAddressesEntityInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this StreetAddressesEntityInterface) l_index)
  (JR.throw (JR.newException "AbstractMethodError" "remove")))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this StreetAddressesEntityInterface) l_address)
  (JR.throw (JR.newException "AbstractMethodError" "add")))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this StreetAddressesEntityInterface) l_address)
  (JR.throw (JR.newException "AbstractMethodError" "update")))

    
(unless (fboundp 'jm_getLastId_0) (cl-defgeneric jm_getLastId_0 (this)))
(cl-defmethod jm_getLastId_0 ((this StreetAddressesEntityInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getLastId")))

    
(unless (fboundp 'jm_getDefault_0) (cl-defgeneric jm_getDefault_0 (this)))
(cl-defmethod jm_getDefault_0 ((this StreetAddressesEntityInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDefault")))

    
(unless (fboundp 'jm_setDefault_1) (cl-defgeneric jm_setDefault_1 (this p1)))
(cl-defmethod jm_setDefault_1 ((this StreetAddressesEntityInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setDefault")))
(JR.inheritStatics "StreetAddressesEntityInterface" "BasicDataTableInterface")


(JR.classPackage "StreetAddressesEntityInterface" "org.allbinary.data.tables.user.address")

