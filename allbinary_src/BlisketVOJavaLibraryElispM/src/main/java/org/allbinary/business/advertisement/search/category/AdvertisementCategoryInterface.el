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
;;;; package org.allbinary.business.advertisement.search.category

(defclass AdvertisementCategoryInterface (JObject)
  ())

(defun AdvertisementCategoryInterface.jnew_0 ()
  (let ((this (make-instance 'AdvertisementCategoryInterface)))
    (AdvertisementCategoryInterface.jinit_0 this)
    this))

(defun AdvertisementCategoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this AdvertisementCategoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toString")))


(JR.classPackage "AdvertisementCategoryInterface" "org.allbinary.business.advertisement.search.category")

