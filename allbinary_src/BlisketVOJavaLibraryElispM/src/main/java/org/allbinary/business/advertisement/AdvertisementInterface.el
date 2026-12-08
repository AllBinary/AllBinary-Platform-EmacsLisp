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
;;;; package org.allbinary.business.advertisement

(defclass AdvertisementInterface (JObject)
  ())

(defun AdvertisementInterface.jnew_0 ()
  (let ((this (make-instance 'AdvertisementInterface)))
    (AdvertisementInterface.jinit_0 this)
    this))

(defun AdvertisementInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getArtist_0) (cl-defgeneric jm_getArtist_0 (this)))
(cl-defmethod jm_getArtist_0 ((this AdvertisementInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getArtist")))

    
(unless (fboundp 'jm_getArtistLink_0) (cl-defgeneric jm_getArtistLink_0 (this)))
(cl-defmethod jm_getArtistLink_0 ((this AdvertisementInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getArtistLink")))

    
(unless (fboundp 'jm_getTitle_0) (cl-defgeneric jm_getTitle_0 (this)))
(cl-defmethod jm_getTitle_0 ((this AdvertisementInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTitle")))

    
(unless (fboundp 'jm_getDateAdded_0) (cl-defgeneric jm_getDateAdded_0 (this)))
(cl-defmethod jm_getDateAdded_0 ((this AdvertisementInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDateAdded")))

    
(unless (fboundp 'jm_getDirectory_0) (cl-defgeneric jm_getDirectory_0 (this)))
(cl-defmethod jm_getDirectory_0 ((this AdvertisementInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDirectory")))

    
(unless (fboundp 'jm_getFramedLink_0) (cl-defgeneric jm_getFramedLink_0 (this)))
(cl-defmethod jm_getFramedLink_0 ((this AdvertisementInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getFramedLink")))

    
(unless (fboundp 'jm_getListPrice_0) (cl-defgeneric jm_getListPrice_0 (this)))
(cl-defmethod jm_getListPrice_0 ((this AdvertisementInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getListPrice")))

    
(unless (fboundp 'jm_getOurPrice_0) (cl-defgeneric jm_getOurPrice_0 (this)))
(cl-defmethod jm_getOurPrice_0 ((this AdvertisementInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getOurPrice")))

    
(unless (fboundp 'jm_getRank_0) (cl-defgeneric jm_getRank_0 (this)))
(cl-defmethod jm_getRank_0 ((this AdvertisementInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getRank")))

    
(unless (fboundp 'jm_getImage_0) (cl-defgeneric jm_getImage_0 (this)))
(cl-defmethod jm_getImage_0 ((this AdvertisementInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getImage")))

    
(unless (fboundp 'jm_getProduct_0) (cl-defgeneric jm_getProduct_0 (this)))
(cl-defmethod jm_getProduct_0 ((this AdvertisementInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getProduct")))

    
(unless (fboundp 'jm_getThumbnail_0) (cl-defgeneric jm_getThumbnail_0 (this)))
(cl-defmethod jm_getThumbnail_0 ((this AdvertisementInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getThumbnail")))

    
(unless (fboundp 'jm_getDisplayInBrowserContraintsInterface_0) (cl-defgeneric jm_getDisplayInBrowserContraintsInterface_0 (this)))
(cl-defmethod jm_getDisplayInBrowserContraintsInterface_0 ((this AdvertisementInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDisplayInBrowserContraintsInterface")))

    
(unless (fboundp 'jm_setArtist_1) (cl-defgeneric jm_setArtist_1 (this p1)))
(cl-defmethod jm_setArtist_1 ((this AdvertisementInterface) l_artist)
  (JR.throw (JR.newException "AbstractMethodError" "setArtist")))

    
(unless (fboundp 'jm_setArtistLink_1) (cl-defgeneric jm_setArtistLink_1 (this p1)))
(cl-defmethod jm_setArtistLink_1 ((this AdvertisementInterface) l_artistLink)
  (JR.throw (JR.newException "AbstractMethodError" "setArtistLink")))

    
(unless (fboundp 'jm_setTitle_1) (cl-defgeneric jm_setTitle_1 (this p1)))
(cl-defmethod jm_setTitle_1 ((this AdvertisementInterface) l_title)
  (JR.throw (JR.newException "AbstractMethodError" "setTitle")))

    
(unless (fboundp 'jm_setDateAdded_1) (cl-defgeneric jm_setDateAdded_1 (this p1)))
(cl-defmethod jm_setDateAdded_1 ((this AdvertisementInterface) l_dateAdded)
  (JR.throw (JR.newException "AbstractMethodError" "setDateAdded")))

    
(unless (fboundp 'jm_setDirectory_1) (cl-defgeneric jm_setDirectory_1 (this p1)))
(cl-defmethod jm_setDirectory_1 ((this AdvertisementInterface) l_directory)
  (JR.throw (JR.newException "AbstractMethodError" "setDirectory")))

    
(unless (fboundp 'jm_setFramedLink_1) (cl-defgeneric jm_setFramedLink_1 (this p1)))
(cl-defmethod jm_setFramedLink_1 ((this AdvertisementInterface) l_framedLink)
  (JR.throw (JR.newException "AbstractMethodError" "setFramedLink")))

    
(unless (fboundp 'jm_setRank_1) (cl-defgeneric jm_setRank_1 (this p1)))
(cl-defmethod jm_setRank_1 ((this AdvertisementInterface) l_rank)
  (JR.throw (JR.newException "AbstractMethodError" "setRank")))

    
(unless (fboundp 'jm_setImage_1) (cl-defgeneric jm_setImage_1 (this p1)))
(cl-defmethod jm_setImage_1 ((this AdvertisementInterface) l_AdvertisementImageInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setImage")))

    
(unless (fboundp 'jm_setProduct_1) (cl-defgeneric jm_setProduct_1 (this p1)))
(cl-defmethod jm_setProduct_1 ((this AdvertisementInterface) l_AdvertisementProductInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setProduct")))

    
(unless (fboundp 'jm_setThumbnail_1) (cl-defgeneric jm_setThumbnail_1 (this p1)))
(cl-defmethod jm_setThumbnail_1 ((this AdvertisementInterface) l_AdvertisementThumbnailInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setThumbnail")))


(JR.classPackage "AdvertisementInterface" "org.allbinary.business.advertisement")

