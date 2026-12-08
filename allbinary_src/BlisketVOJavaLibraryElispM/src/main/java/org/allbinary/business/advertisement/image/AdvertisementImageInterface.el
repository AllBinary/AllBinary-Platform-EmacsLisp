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
;;;; package org.allbinary.business.advertisement.image

(defclass AdvertisementImageInterface (JObject)
  ())

(defun AdvertisementImageInterface.jnew_0 ()
  (let ((this (make-instance 'AdvertisementImageInterface)))
    (AdvertisementImageInterface.jinit_0 this)
    this))

(defun AdvertisementImageInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getFileName_0) (cl-defgeneric jm_getFileName_0 (this)))
(cl-defmethod jm_getFileName_0 ((this AdvertisementImageInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getFileName")))

    
(unless (fboundp 'jm_getUrl_0) (cl-defgeneric jm_getUrl_0 (this)))
(cl-defmethod jm_getUrl_0 ((this AdvertisementImageInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getUrl")))

    
(unless (fboundp 'jm_getTwoDimensionalConstraint_0) (cl-defgeneric jm_getTwoDimensionalConstraint_0 (this)))
(cl-defmethod jm_getTwoDimensionalConstraint_0 ((this AdvertisementImageInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTwoDimensionalConstraint")))


(JR.classPackage "AdvertisementImageInterface" "org.allbinary.business.advertisement.image")

