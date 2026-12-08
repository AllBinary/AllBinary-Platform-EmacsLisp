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

(defclass AdvertisementCampaign (JObject)
  ((f_hashMap :initform nil)))

(JR.registerInterfaces (quote AdvertisementCampaign) (quote (AdvertisementCampaignInterface )))

    
(defun AdvertisementCampaign.jnew_1 (l_hashMap)
  (let ((this (make-instance 'AdvertisementCampaign)))
    (AdvertisementCampaign.jinit_1 this l_hashMap)
    this))

(defun AdvertisementCampaign.jinit_1 (this l_hashMap)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_hashMap) l_hashMap)))
  this)

    
(unless (fboundp 'jm_getComponent_0) (cl-defgeneric jm_getComponent_0 (this)))
(cl-defmethod jm_getComponent_0 ((this AdvertisementCampaign))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this AdvertisementCampaign))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_hashMap) (slot-value (AdvertisementCampaignData.jm_getInstance_0) 'f_NAME))))))

    
(unless (fboundp 'jm_setComponentName_1) (cl-defgeneric jm_setComponentName_1 (this p1)))
(cl-defmethod jm_setComponentName_1 ((this AdvertisementCampaign) l_name)
  (let ()
    (cl-block jreturn
        (jm_put_2 (JR.lexicalField this 'f_hashMap) (DynamicObjectData.jstatic_NAME) l_name))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this AdvertisementCampaign) l_name)
  (let ()
    (cl-block jreturn
        (jm_put_2 (JR.lexicalField this 'f_hashMap) (slot-value (AdvertisementCampaignData.jm_getInstance_0) 'f_NAME) l_name))))

    
(unless (fboundp 'jm_search_1) (cl-defgeneric jm_search_1 (this p1)))
(cl-defmethod jm_search_1 ((this AdvertisementCampaign) l_advertisementSearchInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "AdvertisementCampaign" "AdvertisementCampaignInterface")


(JR.classPackage "AdvertisementCampaign" "org.allbinary.business.advertisement.campaign")

