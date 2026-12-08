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

(defclass AdvertisementsInterface (JObject)
  ())

(defun AdvertisementsInterface.jnew_0 ()
  (let ((this (make-instance 'AdvertisementsInterface)))
    (AdvertisementsInterface.jinit_0 this)
    this))

(defun AdvertisementsInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this AdvertisementsInterface) l_advertisementInterface)
  (JR.throw (JR.newException "AbstractMethodError" "add")))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this AdvertisementsInterface) l_index)
  (JR.throw (JR.newException "AbstractMethodError" "get")))

    
(unless (fboundp 'jm_getCurrentPageNum_0) (cl-defgeneric jm_getCurrentPageNum_0 (this)))
(cl-defmethod jm_getCurrentPageNum_0 ((this AdvertisementsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCurrentPageNum")))

    
(unless (fboundp 'jm_getErrorDescription_0) (cl-defgeneric jm_getErrorDescription_0 (this)))
(cl-defmethod jm_getErrorDescription_0 ((this AdvertisementsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getErrorDescription")))

    
(unless (fboundp 'jm_getErrorNum_0) (cl-defgeneric jm_getErrorNum_0 (this)))
(cl-defmethod jm_getErrorNum_0 ((this AdvertisementsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getErrorNum")))

    
(unless (fboundp 'jm_getNumberOfPosters_0) (cl-defgeneric jm_getNumberOfPosters_0 (this)))
(cl-defmethod jm_getNumberOfPosters_0 ((this AdvertisementsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getNumberOfPosters")))

    
(unless (fboundp 'jm_getNumberOfProductsInPage_0) (cl-defgeneric jm_getNumberOfProductsInPage_0 (this)))
(cl-defmethod jm_getNumberOfProductsInPage_0 ((this AdvertisementsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getNumberOfProductsInPage")))

    
(unless (fboundp 'jm_getStatusCode_0) (cl-defgeneric jm_getStatusCode_0 (this)))
(cl-defmethod jm_getStatusCode_0 ((this AdvertisementsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getStatusCode")))

    
(unless (fboundp 'jm_getTotalNumberOfProducts_0) (cl-defgeneric jm_getTotalNumberOfProducts_0 (this)))
(cl-defmethod jm_getTotalNumberOfProducts_0 ((this AdvertisementsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTotalNumberOfProducts")))

    
(unless (fboundp 'jm_isSearchValid_0) (cl-defgeneric jm_isSearchValid_0 (this)))
(cl-defmethod jm_isSearchValid_0 ((this AdvertisementsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isSearchValid")))

    
(unless (fboundp 'jm_setCurrentPageNum_1) (cl-defgeneric jm_setCurrentPageNum_1 (this p1)))
(cl-defmethod jm_setCurrentPageNum_1 ((this AdvertisementsInterface) l_currentPageNum)
  (JR.throw (JR.newException "AbstractMethodError" "setCurrentPageNum")))

    
(unless (fboundp 'jm_setErrorDescription_1) (cl-defgeneric jm_setErrorDescription_1 (this p1)))
(cl-defmethod jm_setErrorDescription_1 ((this AdvertisementsInterface) l_errorDescription)
  (JR.throw (JR.newException "AbstractMethodError" "setErrorDescription")))

    
(unless (fboundp 'jm_setErrorNum_1) (cl-defgeneric jm_setErrorNum_1 (this p1)))
(cl-defmethod jm_setErrorNum_1 ((this AdvertisementsInterface) l_errorNum)
  (JR.throw (JR.newException "AbstractMethodError" "setErrorNum")))

    
(unless (fboundp 'jm_setNumberOfProductsInPage_1) (cl-defgeneric jm_setNumberOfProductsInPage_1 (this p1)))
(cl-defmethod jm_setNumberOfProductsInPage_1 ((this AdvertisementsInterface) l_numberOfProductsInPage)
  (JR.throw (JR.newException "AbstractMethodError" "setNumberOfProductsInPage")))

    
(unless (fboundp 'jm_setStatusCode_1) (cl-defgeneric jm_setStatusCode_1 (this p1)))
(cl-defmethod jm_setStatusCode_1 ((this AdvertisementsInterface) l_statusCode)
  (JR.throw (JR.newException "AbstractMethodError" "setStatusCode")))

    
(unless (fboundp 'jm_setTotalNumberOfProducts_1) (cl-defgeneric jm_setTotalNumberOfProducts_1 (this p1)))
(cl-defmethod jm_setTotalNumberOfProducts_1 ((this AdvertisementsInterface) l_totalNumberOfProducts)
  (JR.throw (JR.newException "AbstractMethodError" "setTotalNumberOfProducts")))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this AdvertisementsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toString")))


(JR.classPackage "AdvertisementsInterface" "org.allbinary.business.advertisement")

