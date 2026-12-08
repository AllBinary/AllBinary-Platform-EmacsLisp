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

(defclass AdvertisementArea (JObject)
  ((f_name :initform nil)
   (f_storeName :initform nil)
   (f_description :initform nil)
   (f_advertisementAreaConstraintsInterface :initform nil)
   (f_campaign :initform nil)))

(JR.registerInterfaces (quote AdvertisementArea) (quote (AdvertisementAreaInterface )))

    
(defun AdvertisementArea.jnew_1 (l_hashMap)
  (let ((this (make-instance 'AdvertisementArea)))
    (AdvertisementArea.jinit_1 this l_hashMap)
    this))

(defun AdvertisementArea.jinit_1 (this l_hashMap)
    
    
    
    
    
  (let (l_constraintsDomString l_document)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) (jm_get_1 l_hashMap (slot-value (AdvertisementAreaData.jm_getInstance_0) 'f_NAME)))
        (setf (JR.lexicalField this 'f_storeName) (jm_get_1 l_hashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)))
        (setf (JR.lexicalField this 'f_description) (jm_get_1 l_hashMap (slot-value (AdvertisementAreaData.jm_getInstance_0) 'f_DESCRIPTION)))
        (setf l_constraintsDomString (jm_get_1 l_hashMap (slot-value (AdvertisementAreaData.jm_getInstance_0) 'f_CONSTRAINTS)))
        (setf l_document (DomDocumentHelper.jm_create_1 l_constraintsDomString))
        (setf (JR.lexicalField this 'f_advertisementAreaConstraintsInterface) (AdvertisementAreaConstraints.jnew_1 l_document))
        (setf (JR.lexicalField this 'f_campaign) (jm_get_1 l_hashMap (slot-value (AdvertisementCampaignData.jm_getInstance_0) 'f_NAME)))))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this AdvertisementArea))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getStoreName_0) (cl-defgeneric jm_getStoreName_0 (this)))
(cl-defmethod jm_getStoreName_0 ((this AdvertisementArea))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_storeName)))))

    
(unless (fboundp 'jm_getDescription_0) (cl-defgeneric jm_getDescription_0 (this)))
(cl-defmethod jm_getDescription_0 ((this AdvertisementArea))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_description)))))

    
(unless (fboundp 'jm_getConstraints_0) (cl-defgeneric jm_getConstraints_0 (this)))
(cl-defmethod jm_getConstraints_0 ((this AdvertisementArea))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_advertisementAreaConstraintsInterface)))))

    
(unless (fboundp 'jm_getCampaign_0) (cl-defgeneric jm_getCampaign_0 (this)))
(cl-defmethod jm_getCampaign_0 ((this AdvertisementArea))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_campaign)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this AdvertisementArea) l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name))))

    
(unless (fboundp 'jm_setStoreName_1) (cl-defgeneric jm_setStoreName_1 (this p1)))
(cl-defmethod jm_setStoreName_1 ((this AdvertisementArea) l_storeName)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeName) l_storeName))))

    
(unless (fboundp 'jm_setDescription_1) (cl-defgeneric jm_setDescription_1 (this p1)))
(cl-defmethod jm_setDescription_1 ((this AdvertisementArea) l_description)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_description) l_description))))

    
(unless (fboundp 'jm_setConstraints_1) (cl-defgeneric jm_setConstraints_1 (this p1)))
(cl-defmethod jm_setConstraints_1 ((this AdvertisementArea) l_advertisementConstraintsInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_advertisementAreaConstraintsInterface) (JR.lexicalField this 'f_advertisementAreaConstraintsInterface)))))

    
(unless (fboundp 'jm_setCampaign_1) (cl-defgeneric jm_setCampaign_1 (this p1)))
(cl-defmethod jm_setCampaign_1 ((this AdvertisementArea) l_campaign)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_campaign) l_campaign))))
(JR.inheritStatics "AdvertisementArea" "AdvertisementAreaInterface")


(JR.classPackage "AdvertisementArea" "org.allbinary.business.advertisement.area")

