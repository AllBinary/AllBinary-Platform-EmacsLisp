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
;;;; package org.allbinary.business.advertisement.thumbnail

(defclass AdvertisementThumbnailInterface (JObject)
  ())

(JR.registerInterfaces (quote AdvertisementThumbnailInterface) (quote (AdvertisementImageInterface )))

(defun AdvertisementThumbnailInterface.jnew_0 ()
  (let ((this (make-instance 'AdvertisementThumbnailInterface)))
    (AdvertisementThumbnailInterface.jinit_0 this)
    this))

(defun AdvertisementThumbnailInterface.jinit_0 (this)
  this)
(JR.inheritStatics "AdvertisementThumbnailInterface" "AdvertisementImageInterface")


(JR.classPackage "AdvertisementThumbnailInterface" "org.allbinary.business.advertisement.thumbnail")

