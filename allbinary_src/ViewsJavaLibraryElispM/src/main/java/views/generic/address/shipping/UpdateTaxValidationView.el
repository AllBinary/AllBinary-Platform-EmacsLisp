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
;;;; package views.generic.address.shipping

(defclass UpdateTaxValidationView (ShippingAddressView)
  ())

(JR.registerInterfaces (quote UpdateTaxValidationView) (quote (ValidationComponentInterface )))

    
(defun UpdateTaxValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'UpdateTaxValidationView)))
    (UpdateTaxValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun UpdateTaxValidationView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ShippingAddressView" 1 this l_transformInfoInterface) nil)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this UpdateTaxValidationView))
  (let (l_storeFrontInterface l_billingAddressesEntity l_streetAddressList l_count l_size l_aStreetAddress l_index)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_streetAddress) (StreetAddress.jnew_1 (jm_getRequest_0 this)))
        (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (jm_getStoreName_0 (jm_getTransformInfoInterface_0 this))))
        (if (eq (jm_isValid_2 (jm_getInstance_2 (TaxFactory.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) l_storeFrontInterface) (JR.lexicalField this 'f_streetAddress) l_storeFrontInterface) nil)
            (progn
            (cl-return-from jreturn nil)))
        (setf l_billingAddressesEntity (ShippingAddressesEntity.jnew_1 (jm_getUserName_0 (jm_getWeblisketSession_0 this))))
        (setf l_streetAddressList (jm_get_0 l_billingAddressesEntity))
        (if (null l_streetAddressList)
            (progn
            (cl-return-from jreturn nil)))
        (setf l_count 0)
        (setf l_size (jm_size_0 l_streetAddressList))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_aStreetAddress (jm_get_1 l_streetAddressList l_index))
            (if (= (jm_compareTo_1 (jm_getName_0 l_aStreetAddress) (ShippingAddressData.jstatic_TAX)) 0)
                (progn
                (setf l_count (JR.i32 (+ l_count 1))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (if (/= l_count 1)
            (progn
            (cl-return-from jreturn nil)))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this UpdateTaxValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn "Unable to update tax location."))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this UpdateTaxValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this UpdateTaxValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this UpdateTaxValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote ShippingAddressView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "UpdateTaxValidationView" "ShippingAddressView")
(JR.inheritStatics "UpdateTaxValidationView" "ValidationComponentInterface")


(JR.classPackage "UpdateTaxValidationView" "views.generic.address.shipping")

