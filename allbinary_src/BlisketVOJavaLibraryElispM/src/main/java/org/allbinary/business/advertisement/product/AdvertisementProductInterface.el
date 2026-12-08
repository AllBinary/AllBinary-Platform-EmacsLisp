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
;;;; package org.allbinary.business.advertisement.product

(defclass AdvertisementProductInterface (JObject)
  ())

(defun AdvertisementProductInterface.jnew_0 ()
  (let ((this (make-instance 'AdvertisementProductInterface)))
    (AdvertisementProductInterface.jinit_0 this)
    this))

(defun AdvertisementProductInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this AdvertisementProductInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getType")))

    
(unless (fboundp 'jm_getLink_0) (cl-defgeneric jm_getLink_0 (this)))
(cl-defmethod jm_getLink_0 ((this AdvertisementProductInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getLink")))

    
(unless (fboundp 'jm_getNumber_0) (cl-defgeneric jm_getNumber_0 (this)))
(cl-defmethod jm_getNumber_0 ((this AdvertisementProductInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getNumber")))

    
(unless (fboundp 'jm_getTwoDimensionalConstraint_0) (cl-defgeneric jm_getTwoDimensionalConstraint_0 (this)))
(cl-defmethod jm_getTwoDimensionalConstraint_0 ((this AdvertisementProductInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTwoDimensionalConstraint")))


(JR.classPackage "AdvertisementProductInterface" "org.allbinary.business.advertisement.product")

