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

(defclass AdvertisementCampaignsInterface (JObject)
  ())

(defun AdvertisementCampaignsInterface.jnew_0 ()
  (let ((this (make-instance 'AdvertisementCampaignsInterface)))
    (AdvertisementCampaignsInterface.jinit_0 this)
    this))

(defun AdvertisementCampaignsInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this AdvertisementCampaignsInterface) l_advertisementInterface)
  (JR.throw (JR.newException "AbstractMethodError" "add")))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this AdvertisementCampaignsInterface) l_index)
  (JR.throw (JR.newException "AbstractMethodError" "get")))

    
(unless (fboundp 'jm_size_0) (cl-defgeneric jm_size_0 (this)))
(cl-defmethod jm_size_0 ((this AdvertisementCampaignsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "size")))

    
(unless (fboundp 'jm_isEnabled_0) (cl-defgeneric jm_isEnabled_0 (this)))
(cl-defmethod jm_isEnabled_0 ((this AdvertisementCampaignsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isEnabled")))


(JR.classPackage "AdvertisementCampaignsInterface" "org.allbinary.business.advertisement.campaign")

