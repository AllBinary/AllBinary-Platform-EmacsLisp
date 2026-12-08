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
;;;; package org.allbinary.business.advertisement.product

(defclass AdvertisementProduct (JObject)
  ((f_type :initform nil)
   (f_link :initform nil)
   (f_number :initform 0)
   (f_constraint :initform nil)))

(JR.registerInterfaces (quote AdvertisementProduct) (quote (AdvertisementProductInterface )))

    
(defun AdvertisementProduct.jnew_0 ()
  (let ((this (make-instance 'AdvertisementProduct)))
    (AdvertisementProduct.jinit_0 this)
    this))

(defun AdvertisementProduct.jinit_0 (this)
    
    
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this AdvertisementProduct))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_type)))))

    
(unless (fboundp 'jm_getLink_0) (cl-defgeneric jm_getLink_0 (this)))
(cl-defmethod jm_getLink_0 ((this AdvertisementProduct))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_link)))))

    
(unless (fboundp 'jm_getNumber_0) (cl-defgeneric jm_getNumber_0 (this)))
(cl-defmethod jm_getNumber_0 ((this AdvertisementProduct))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_number)))))

    
(unless (fboundp 'jm_getTwoDimensionalConstraint_0) (cl-defgeneric jm_getTwoDimensionalConstraint_0 (this)))
(cl-defmethod jm_getTwoDimensionalConstraint_0 ((this AdvertisementProduct))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_constraint)))))
(JR.inheritStatics "AdvertisementProduct" "AdvertisementProductInterface")


(JR.classPackage "AdvertisementProduct" "org.allbinary.business.advertisement.product")

