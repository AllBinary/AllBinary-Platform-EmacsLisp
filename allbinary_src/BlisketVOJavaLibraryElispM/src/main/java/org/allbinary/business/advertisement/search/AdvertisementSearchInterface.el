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
;;;; package org.allbinary.business.advertisement.search

(defclass AdvertisementSearchInterface (JObject)
  ())

(defun AdvertisementSearchInterface.jnew_0 ()
  (let ((this (make-instance 'AdvertisementSearchInterface)))
    (AdvertisementSearchInterface.jinit_0 this)
    this))

(defun AdvertisementSearchInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getWebSite_0) (cl-defgeneric jm_getWebSite_0 (this)))
(cl-defmethod jm_getWebSite_0 ((this AdvertisementSearchInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getWebSite")))

    
(unless (fboundp 'jm_getCategory_0) (cl-defgeneric jm_getCategory_0 (this)))
(cl-defmethod jm_getCategory_0 ((this AdvertisementSearchInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCategory")))

    
(unless (fboundp 'jm_getSizeConstraints_0) (cl-defgeneric jm_getSizeConstraints_0 (this)))
(cl-defmethod jm_getSizeConstraints_0 ((this AdvertisementSearchInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSizeConstraints")))

    
(unless (fboundp 'jm_getPricingConstraints_0) (cl-defgeneric jm_getPricingConstraints_0 (this)))
(cl-defmethod jm_getPricingConstraints_0 ((this AdvertisementSearchInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPricingConstraints")))

    
(unless (fboundp 'jm_getPageNumber_0) (cl-defgeneric jm_getPageNumber_0 (this)))
(cl-defmethod jm_getPageNumber_0 ((this AdvertisementSearchInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPageNumber")))

    
(unless (fboundp 'jm_getProductsPerPage_0) (cl-defgeneric jm_getProductsPerPage_0 (this)))
(cl-defmethod jm_getProductsPerPage_0 ((this AdvertisementSearchInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getProductsPerPage")))

    
(unless (fboundp 'jm_getSearchParams_0) (cl-defgeneric jm_getSearchParams_0 (this)))
(cl-defmethod jm_getSearchParams_0 ((this AdvertisementSearchInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSearchParams")))

    
(unless (fboundp 'jm_setCategory_1) (cl-defgeneric jm_setCategory_1 (this p1)))
(cl-defmethod jm_setCategory_1 ((this AdvertisementSearchInterface) l_advertisementCategoryInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setCategory")))

    
(unless (fboundp 'jm_setSizeConstraints_1) (cl-defgeneric jm_setSizeConstraints_1 (this p1)))
(cl-defmethod jm_setSizeConstraints_1 ((this AdvertisementSearchInterface) l_twoDimensionConstraintsInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setSizeConstraints")))

    
(unless (fboundp 'jm_setPricingConstraints_1) (cl-defgeneric jm_setPricingConstraints_1 (this p1)))
(cl-defmethod jm_setPricingConstraints_1 ((this AdvertisementSearchInterface) l_priceConstraintInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setPricingConstraints")))

    
(unless (fboundp 'jm_setPageNumber_1) (cl-defgeneric jm_setPageNumber_1 (this p1)))
(cl-defmethod jm_setPageNumber_1 ((this AdvertisementSearchInterface) l_pageNumber)
  (JR.throw (JR.newException "AbstractMethodError" "setPageNumber")))

    
(unless (fboundp 'jm_setProductsPerPage_1) (cl-defgeneric jm_setProductsPerPage_1 (this p1)))
(cl-defmethod jm_setProductsPerPage_1 ((this AdvertisementSearchInterface) l_productsPerPage)
  (JR.throw (JR.newException "AbstractMethodError" "setProductsPerPage")))

    
(unless (fboundp 'jm_setSearchParams_1) (cl-defgeneric jm_setSearchParams_1 (this p1)))
(cl-defmethod jm_setSearchParams_1 ((this AdvertisementSearchInterface) l_columnAndKeywordHashMap)
  (JR.throw (JR.newException "AbstractMethodError" "setSearchParams")))


(JR.classPackage "AdvertisementSearchInterface" "org.allbinary.business.advertisement.search")

