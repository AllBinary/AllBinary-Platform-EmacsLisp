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

(defclass AdvertisementAreaInterface (JObject)
  ())

(defun AdvertisementAreaInterface.jnew_0 ()
  (let ((this (make-instance 'AdvertisementAreaInterface)))
    (AdvertisementAreaInterface.jinit_0 this)
    this))

(defun AdvertisementAreaInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this AdvertisementAreaInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_getStoreName_0) (cl-defgeneric jm_getStoreName_0 (this)))
(cl-defmethod jm_getStoreName_0 ((this AdvertisementAreaInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getStoreName")))

    
(unless (fboundp 'jm_getDescription_0) (cl-defgeneric jm_getDescription_0 (this)))
(cl-defmethod jm_getDescription_0 ((this AdvertisementAreaInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDescription")))

    
(unless (fboundp 'jm_getConstraints_0) (cl-defgeneric jm_getConstraints_0 (this)))
(cl-defmethod jm_getConstraints_0 ((this AdvertisementAreaInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getConstraints")))

    
(unless (fboundp 'jm_getCampaign_0) (cl-defgeneric jm_getCampaign_0 (this)))
(cl-defmethod jm_getCampaign_0 ((this AdvertisementAreaInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCampaign")))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this AdvertisementAreaInterface) l_name)
  (JR.throw (JR.newException "AbstractMethodError" "setName")))

    
(unless (fboundp 'jm_setStoreName_1) (cl-defgeneric jm_setStoreName_1 (this p1)))
(cl-defmethod jm_setStoreName_1 ((this AdvertisementAreaInterface) l_storeName)
  (JR.throw (JR.newException "AbstractMethodError" "setStoreName")))

    
(unless (fboundp 'jm_setDescription_1) (cl-defgeneric jm_setDescription_1 (this p1)))
(cl-defmethod jm_setDescription_1 ((this AdvertisementAreaInterface) l_description)
  (JR.throw (JR.newException "AbstractMethodError" "setDescription")))

    
(unless (fboundp 'jm_setConstraints_1) (cl-defgeneric jm_setConstraints_1 (this p1)))
(cl-defmethod jm_setConstraints_1 ((this AdvertisementAreaInterface) l_advertisementConstraintsInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setConstraints")))

    
(unless (fboundp 'jm_setCampaign_1) (cl-defgeneric jm_setCampaign_1 (this p1)))
(cl-defmethod jm_setCampaign_1 ((this AdvertisementAreaInterface) l_campaign)
  (JR.throw (JR.newException "AbstractMethodError" "setCampaign")))


(JR.classPackage "AdvertisementAreaInterface" "org.allbinary.business.advertisement.area")

