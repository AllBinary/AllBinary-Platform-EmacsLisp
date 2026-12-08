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

(defclass AdvertisementCampaigns (JObject)
  ((f_advertisementsVector :initform nil)))

(JR.registerInterfaces (quote AdvertisementCampaigns) (quote (AdvertisementCampaignsInterface )))

    
(defun AdvertisementCampaigns.jnew_1 (l_vector)
  (let ((this (make-instance 'AdvertisementCampaigns)))
    (AdvertisementCampaigns.jinit_1 this l_vector)
    this))

(defun AdvertisementCampaigns.jinit_1 (this l_vector)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_advertisementsVector) (JR.lexicalField this 'f_advertisementsVector))))
  this)

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this AdvertisementCampaigns) l_advertisementInterface)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_advertisementsVector) l_advertisementInterface))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this AdvertisementCampaigns) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_advertisementsVector) l_index)))))

    
(unless (fboundp 'jm_size_0) (cl-defgeneric jm_size_0 (this)))
(cl-defmethod jm_size_0 ((this AdvertisementCampaigns))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_size_0 (JR.lexicalField this 'f_advertisementsVector))))))

    
(unless (fboundp 'jm_isEnabled_0) (cl-defgeneric jm_isEnabled_0 (this)))
(cl-defmethod jm_isEnabled_0 ((this AdvertisementCampaigns))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_search_1) (cl-defgeneric jm_search_1 (this p1)))
(cl-defmethod jm_search_1 ((this AdvertisementCampaigns) l_advertisementSearchInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "AdvertisementCampaigns" "AdvertisementCampaignsInterface")


(JR.classPackage "AdvertisementCampaigns" "org.allbinary.business.advertisement.campaign")

