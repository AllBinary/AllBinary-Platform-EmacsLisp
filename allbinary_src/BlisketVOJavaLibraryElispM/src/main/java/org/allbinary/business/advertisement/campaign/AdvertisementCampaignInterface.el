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
;;;; package org.allbinary.business.advertisement.campaign

(defclass AdvertisementCampaignInterface (JObject)
  ())

(defun AdvertisementCampaignInterface.jnew_0 ()
  (let ((this (make-instance 'AdvertisementCampaignInterface)))
    (AdvertisementCampaignInterface.jinit_0 this)
    this))

(defun AdvertisementCampaignInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this AdvertisementCampaignInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_getComponent_0) (cl-defgeneric jm_getComponent_0 (this)))
(cl-defmethod jm_getComponent_0 ((this AdvertisementCampaignInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getComponent")))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this AdvertisementCampaignInterface) l_name)
  (JR.throw (JR.newException "AbstractMethodError" "setName")))

    
(unless (fboundp 'jm_setComponentName_1) (cl-defgeneric jm_setComponentName_1 (this p1)))
(cl-defmethod jm_setComponentName_1 ((this AdvertisementCampaignInterface) l_name)
  (JR.throw (JR.newException "AbstractMethodError" "setComponentName")))

    
(unless (fboundp 'jm_search_1) (cl-defgeneric jm_search_1 (this p1)))
(cl-defmethod jm_search_1 ((this AdvertisementCampaignInterface) l_advertisementSearchInterface)
  (JR.throw (JR.newException "AbstractMethodError" "search")))


(JR.classPackage "AdvertisementCampaignInterface" "org.allbinary.business.advertisement.campaign")

