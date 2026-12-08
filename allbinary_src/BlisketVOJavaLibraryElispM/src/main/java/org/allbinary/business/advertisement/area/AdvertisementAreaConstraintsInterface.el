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
;;;; package org.allbinary.business.advertisement.area

(defclass AdvertisementAreaConstraintsInterface (JObject)
  ())

(defun AdvertisementAreaConstraintsInterface.jnew_0 ()
  (let ((this (make-instance 'AdvertisementAreaConstraintsInterface)))
    (AdvertisementAreaConstraintsInterface.jinit_0 this)
    this))

(defun AdvertisementAreaConstraintsInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getDisplayInBrowserContraints_0) (cl-defgeneric jm_getDisplayInBrowserContraints_0 (this)))
(cl-defmethod jm_getDisplayInBrowserContraints_0 ((this AdvertisementAreaConstraintsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDisplayInBrowserContraints")))

    
(unless (fboundp 'jm_getTwoDimensionContraints_0) (cl-defgeneric jm_getTwoDimensionContraints_0 (this)))
(cl-defmethod jm_getTwoDimensionContraints_0 ((this AdvertisementAreaConstraintsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTwoDimensionContraints")))


(JR.classPackage "AdvertisementAreaConstraintsInterface" "org.allbinary.business.advertisement.area")

