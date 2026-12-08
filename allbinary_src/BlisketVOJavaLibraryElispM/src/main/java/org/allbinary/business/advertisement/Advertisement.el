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

(defclass Advertisement (JObject)
  ((f_artist :initform nil)
   (f_artistLink :initform nil)
   (f_title :initform nil)
   (f_dateAdded :initform nil)
   (f_directory :initform nil)
   (f_framedLink :initform nil)
   (f_rank :initform 0)
   (f_listPrice :initform nil)
   (f_ourPrice :initform nil)
   (f_image :initform nil)
   (f_product :initform nil)
   (f_thumbnail :initform nil)
   (f_displayInBrowserContraintsInterface :initform nil)))

(JR.registerInterfaces (quote Advertisement) (quote (AdvertisementInterface )))

    
(defun Advertisement.jnew_0 ()
  (let ((this (make-instance 'Advertisement)))
    (Advertisement.jinit_0 this)
    this))

(defun Advertisement.jinit_0 (this)
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_displayInBrowserContraintsInterface) nil)))
  this)

    
(unless (fboundp 'jm_getArtist_0) (cl-defgeneric jm_getArtist_0 (this)))
(cl-defmethod jm_getArtist_0 ((this Advertisement))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_artist)))))

    
(unless (fboundp 'jm_setArtist_1) (cl-defgeneric jm_setArtist_1 (this p1)))
(cl-defmethod jm_setArtist_1 ((this Advertisement) l_artist)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_artist) l_artist))))

    
(unless (fboundp 'jm_getArtistLink_0) (cl-defgeneric jm_getArtistLink_0 (this)))
(cl-defmethod jm_getArtistLink_0 ((this Advertisement))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_artistLink)))))

    
(unless (fboundp 'jm_setArtistLink_1) (cl-defgeneric jm_setArtistLink_1 (this p1)))
(cl-defmethod jm_setArtistLink_1 ((this Advertisement) l_artistLink)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_artistLink) l_artistLink))))

    
(unless (fboundp 'jm_getTitle_0) (cl-defgeneric jm_getTitle_0 (this)))
(cl-defmethod jm_getTitle_0 ((this Advertisement))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_title)))))

    
(unless (fboundp 'jm_setTitle_1) (cl-defgeneric jm_setTitle_1 (this p1)))
(cl-defmethod jm_setTitle_1 ((this Advertisement) l_title)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_title) l_title))))

    
(unless (fboundp 'jm_getDateAdded_0) (cl-defgeneric jm_getDateAdded_0 (this)))
(cl-defmethod jm_getDateAdded_0 ((this Advertisement))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_dateAdded)))))

    
(unless (fboundp 'jm_setDateAdded_1) (cl-defgeneric jm_setDateAdded_1 (this p1)))
(cl-defmethod jm_setDateAdded_1 ((this Advertisement) l_dateAdded)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_dateAdded) l_dateAdded))))

    
(unless (fboundp 'jm_getDirectory_0) (cl-defgeneric jm_getDirectory_0 (this)))
(cl-defmethod jm_getDirectory_0 ((this Advertisement))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_directory)))))

    
(unless (fboundp 'jm_setDirectory_1) (cl-defgeneric jm_setDirectory_1 (this p1)))
(cl-defmethod jm_setDirectory_1 ((this Advertisement) l_directory)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_directory) l_directory))))

    
(unless (fboundp 'jm_getFramedLink_0) (cl-defgeneric jm_getFramedLink_0 (this)))
(cl-defmethod jm_getFramedLink_0 ((this Advertisement))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_framedLink)))))

    
(unless (fboundp 'jm_setFramedLink_1) (cl-defgeneric jm_setFramedLink_1 (this p1)))
(cl-defmethod jm_setFramedLink_1 ((this Advertisement) l_framedLink)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_framedLink) l_framedLink))))

    
(unless (fboundp 'jm_getListPrice_0) (cl-defgeneric jm_getListPrice_0 (this)))
(cl-defmethod jm_getListPrice_0 ((this Advertisement))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_listPrice)))))

    
(unless (fboundp 'jm_setListPrice_1) (cl-defgeneric jm_setListPrice_1 (this p1)))
(cl-defmethod jm_setListPrice_1 ((this Advertisement) l_listPrice)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_listPrice) l_listPrice))))

    
(unless (fboundp 'jm_getOurPrice_0) (cl-defgeneric jm_getOurPrice_0 (this)))
(cl-defmethod jm_getOurPrice_0 ((this Advertisement))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ourPrice)))))

    
(unless (fboundp 'jm_setOurPrice_1) (cl-defgeneric jm_setOurPrice_1 (this p1)))
(cl-defmethod jm_setOurPrice_1 ((this Advertisement) l_ourPrice)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ourPrice) l_ourPrice))))

    
(unless (fboundp 'jm_getRank_0) (cl-defgeneric jm_getRank_0 (this)))
(cl-defmethod jm_getRank_0 ((this Advertisement))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rank)))))

    
(unless (fboundp 'jm_setRank_1) (cl-defgeneric jm_setRank_1 (this p1)))
(cl-defmethod jm_setRank_1 ((this Advertisement) l_rank)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rank) l_rank))))

    
(unless (fboundp 'jm_getImage_0) (cl-defgeneric jm_getImage_0 (this)))
(cl-defmethod jm_getImage_0 ((this Advertisement))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_image)))))

    
(unless (fboundp 'jm_setImage_1) (cl-defgeneric jm_setImage_1 (this p1)))
(cl-defmethod jm_setImage_1 ((this Advertisement) l_image)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_image) l_image))))

    
(unless (fboundp 'jm_getProduct_0) (cl-defgeneric jm_getProduct_0 (this)))
(cl-defmethod jm_getProduct_0 ((this Advertisement))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_product)))))

    
(unless (fboundp 'jm_setProduct_1) (cl-defgeneric jm_setProduct_1 (this p1)))
(cl-defmethod jm_setProduct_1 ((this Advertisement) l_product)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_product) l_product))))

    
(unless (fboundp 'jm_getThumbnail_0) (cl-defgeneric jm_getThumbnail_0 (this)))
(cl-defmethod jm_getThumbnail_0 ((this Advertisement))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_thumbnail)))))

    
(unless (fboundp 'jm_setThumbnail_1) (cl-defgeneric jm_setThumbnail_1 (this p1)))
(cl-defmethod jm_setThumbnail_1 ((this Advertisement) l_thumbnail)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_thumbnail) l_thumbnail))))

    
(unless (fboundp 'jm_getDisplayInBrowserContraintsInterface_0) (cl-defgeneric jm_getDisplayInBrowserContraintsInterface_0 (this)))
(cl-defmethod jm_getDisplayInBrowserContraintsInterface_0 ((this Advertisement))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_displayInBrowserContraintsInterface)))))
(JR.inheritStatics "Advertisement" "AdvertisementInterface")


(JR.classPackage "Advertisement" "org.allbinary.business.advertisement")

