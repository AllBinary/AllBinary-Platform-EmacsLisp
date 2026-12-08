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

(defclass AdvertisementThumbnail (JObject)
  ((f_imageFileName :initform nil)
   (f_imageUrl :initform nil)
   (f_constraint :initform nil)))

(JR.registerInterfaces (quote AdvertisementThumbnail) (quote (AdvertisementThumbnailInterface )))

    
(defun AdvertisementThumbnail.jnew_0 ()
  (let ((this (make-instance 'AdvertisementThumbnail)))
    (AdvertisementThumbnail.jinit_0 this)
    this))

(defun AdvertisementThumbnail.jinit_0 (this)
    
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getFileName_0) (cl-defgeneric jm_getFileName_0 (this)))
(cl-defmethod jm_getFileName_0 ((this AdvertisementThumbnail))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageFileName)))))

    
(unless (fboundp 'jm_getUrl_0) (cl-defgeneric jm_getUrl_0 (this)))
(cl-defmethod jm_getUrl_0 ((this AdvertisementThumbnail))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageUrl)))))

    
(unless (fboundp 'jm_getTwoDimensionalConstraint_0) (cl-defgeneric jm_getTwoDimensionalConstraint_0 (this)))
(cl-defmethod jm_getTwoDimensionalConstraint_0 ((this AdvertisementThumbnail))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_constraint)))))
(JR.inheritStatics "AdvertisementThumbnail" "AdvertisementThumbnailInterface")


(JR.classPackage "AdvertisementThumbnail" "org.allbinary.business.advertisement.thumbnail")

