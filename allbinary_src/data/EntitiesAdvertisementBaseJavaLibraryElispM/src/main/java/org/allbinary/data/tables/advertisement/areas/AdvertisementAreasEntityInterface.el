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
;;;; package org.allbinary.data.tables.advertisement.areas

(defclass AdvertisementAreasEntityInterface (JObject)
  ())

(JR.registerInterfaces (quote AdvertisementAreasEntityInterface) (quote (BasicDataTableInterface )))

(defun AdvertisementAreasEntityInterface.jnew_0 ()
  (let ((this (make-instance 'AdvertisementAreasEntityInterface)))
    (AdvertisementAreasEntityInterface.jinit_0 this)
    this))

(defun AdvertisementAreasEntityInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this AdvertisementAreasEntityInterface) l_storeName)
  (JR.throw (JR.newException "AbstractMethodError" "get")))

    
(unless (fboundp 'jm_get_2) (cl-defgeneric jm_get_2 (this p1 p2)))
(cl-defmethod jm_get_2 ((this AdvertisementAreasEntityInterface) l_storeName l_advertisementAreaName)
  (JR.throw (JR.newException "AbstractMethodError" "get")))

    
(unless (fboundp 'jm_delete_1) (cl-defgeneric jm_delete_1 (this p1)))
(cl-defmethod jm_delete_1 ((this AdvertisementAreasEntityInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "delete")))

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this AdvertisementAreasEntityInterface) l_values)
  (JR.throw (JR.newException "AbstractMethodError" "insert")))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this AdvertisementAreasEntityInterface) l_updatedValues)
  (JR.throw (JR.newException "AbstractMethodError" "update")))
(JR.inheritStatics "AdvertisementAreasEntityInterface" "BasicDataTableInterface")


(JR.classPackage "AdvertisementAreasEntityInterface" "org.allbinary.data.tables.advertisement.areas")

