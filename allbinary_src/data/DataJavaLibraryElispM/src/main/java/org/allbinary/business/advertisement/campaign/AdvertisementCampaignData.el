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

(defclass AdvertisementCampaignData (JObject)
  ((f_NAME :initform nil)
   (f_DESCRIPTION :initform nil)
   (f_CONFIG :initform nil)))

(defvar AdvertisementCampaignData.jcell_instance :jnone)
(defun AdvertisementCampaignData.jstatic_instance ()
  (when (eq AdvertisementCampaignData.jcell_instance :jnone) (setq AdvertisementCampaignData.jcell_instance nil) (setq AdvertisementCampaignData.jcell_instance (AdvertisementCampaignData.jnew_0)))
  AdvertisementCampaignData.jcell_instance)
(defun AdvertisementCampaignData.jset_instance (value) (setq AdvertisementCampaignData.jcell_instance value))
(gv-define-simple-setter AdvertisementCampaignData.jstatic_instance AdvertisementCampaignData.jset_instance)

    
(defun AdvertisementCampaignData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AdvertisementCampaignData.jstatic_instance)))))

    
(defun AdvertisementCampaignData.jnew_0 ()
  (let ((this (make-instance 'AdvertisementCampaignData)))
    (AdvertisementCampaignData.jinit_0 this)
    this))

(defun AdvertisementCampaignData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "ADVERTISEMENTCAMPAIGN_NAME")
    (setf (slot-value this 'f_DESCRIPTION) "ADVERTISEMENTCAMPAIGN_DESCRIPTION")
    (setf (slot-value this 'f_CONFIG) "ADVERTISEMENTCAMPAIGN_CONFIG")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "AdvertisementCampaignData" "org.allbinary.business.advertisement.campaign")

