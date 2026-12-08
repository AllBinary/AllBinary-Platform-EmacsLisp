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

(defclass TaxValidationView (ShippingAddressView)
  ())

(JR.registerInterfaces (quote TaxValidationView) (quote (ValidationComponentInterface )))

    
(defun TaxValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'TaxValidationView)))
    (TaxValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun TaxValidationView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ShippingAddressView" 1 this l_transformInfoInterface) nil)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this TaxValidationView))
  (let (l_billingAddressesEntity l_streetAddressList l_size l_aStreetAddress l_index)
    (cl-block jreturn
        (setf l_billingAddressesEntity (ShippingAddressesEntity.jnew_1 (jm_getUserName_0 (jm_getWeblisketSession_0 this))))
        (setf l_streetAddressList (jm_get_0 l_billingAddressesEntity))
        (if (null l_streetAddressList)
            (progn
            (cl-return-from jreturn nil)))
        (setf l_size (jm_size_0 l_streetAddressList))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_aStreetAddress (jm_get_1 l_streetAddressList l_index))
            (if (= (jm_compareTo_1 (jm_getName_0 l_aStreetAddress) (ShippingAddressData.jstatic_TAX)) 0)
                (progn
                (setf (JR.lexicalField this 'f_streetAddress) l_aStreetAddress)
                (cl-return-from jreturn t))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this TaxValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this TaxValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this TaxValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this TaxValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote ShippingAddressView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "TaxValidationView" "ShippingAddressView")
(JR.inheritStatics "TaxValidationView" "ValidationComponentInterface")


(JR.classPackage "TaxValidationView" "views.generic.address.shipping")

