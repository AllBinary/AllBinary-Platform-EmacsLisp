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

(defclass AddTaxValidationView (ShippingAddressView)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote AddTaxValidationView) (quote (ValidationComponentInterface )))

    
(defun AddTaxValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'AddTaxValidationView)))
    (AddTaxValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun AddTaxValidationView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ShippingAddressView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this AddTaxValidationView))
  (let (l_storeFrontInterface l_taxInterface l_billingAddressesEntity l_streetAddressList l_size l_aStreetAddress l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (JR.lexicalField this 'f_streetAddress) (StreetAddress.jnew_1 (jm_getRequest_0 this)))
            (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (jm_getStoreName_0 (jm_getTransformInfoInterface_0 this))))
            (setf l_taxInterface (jm_getInstance_2 (TaxFactory.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) l_storeFrontInterface))
            (if (null l_taxInterface)
                (progn
                (cl-return-from jreturn nil)))
            (if (eq (jm_isValid_2 l_taxInterface (JR.lexicalField this 'f_streetAddress) l_storeFrontInterface) nil)
                (progn
                (cl-return-from jreturn nil)))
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
                    (cl-return-from jreturn nil))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this AddTaxValidationView))
  (let (l_stringBuffer l_storeFrontInterface l_taxInterface l_billingAddressesEntity l_streetAddressList l_size l_aStreetAddress l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (jm_getStoreName_0 (jm_getTransformInfoInterface_0 this))))
            (setf l_taxInterface (jm_getInstance_2 (TaxFactory.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) l_storeFrontInterface))
            (if (null l_taxInterface)
                (progn
                (jm_append_1 l_stringBuffer "Unable to Load Tax Component<br/>"))
                (progn
                (if (eq (jm_isValid_2 l_taxInterface (JR.lexicalField this 'f_streetAddress) l_storeFrontInterface) nil)
                    (progn
                    (jm_append_1 l_stringBuffer "Unable to validate address with Tax Component<br/>")))))
            (setf l_billingAddressesEntity (ShippingAddressesEntity.jnew_1 (jm_getUserName_0 (jm_getWeblisketSession_0 this))))
            (setf l_streetAddressList (jm_get_0 l_billingAddressesEntity))
            (setf l_size (jm_size_0 l_streetAddressList))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_aStreetAddress (jm_get_1 l_streetAddressList l_index))
                (if (= (jm_compareTo_1 (jm_getName_0 l_aStreetAddress) (ShippingAddressData.jstatic_TAX)) 0)
                    (progn
                    (jm_append_1 l_stringBuffer "Not a valid tax location<br/>"))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to create validateInfo" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Creating ValidationInfo"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this AddTaxValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this AddTaxValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this AddTaxValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote ShippingAddressView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "AddTaxValidationView" "ShippingAddressView")
(JR.inheritStatics "AddTaxValidationView" "ValidationComponentInterface")


(JR.classPackage "AddTaxValidationView" "views.generic.address.shipping")

