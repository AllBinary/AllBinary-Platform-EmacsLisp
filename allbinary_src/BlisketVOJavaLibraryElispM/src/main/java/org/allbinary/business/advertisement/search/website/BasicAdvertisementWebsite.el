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
;;;; package org.allbinary.business.advertisement.search.website

(defclass BasicAdvertisementWebsite (JObject)
  ((f_websiteId :initform nil)))

(JR.registerInterfaces (quote BasicAdvertisementWebsite) (quote (AdvertisementWebsiteInterface )))

    
(defun BasicAdvertisementWebsite.jnew_1 (l_websiteId)
  (let ((this (make-instance 'BasicAdvertisementWebsite)))
    (BasicAdvertisementWebsite.jinit_1 this l_websiteId)
    this))

(defun BasicAdvertisementWebsite.jinit_1 (this l_websiteId)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_websiteId) l_websiteId)))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BasicAdvertisementWebsite))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_websiteId)))))
(JR.inheritStatics "BasicAdvertisementWebsite" "AdvertisementWebsiteInterface")


(JR.classPackage "BasicAdvertisementWebsite" "org.allbinary.business.advertisement.search.website")

