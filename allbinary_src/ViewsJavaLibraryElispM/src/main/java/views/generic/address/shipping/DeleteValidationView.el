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

(defclass DeleteValidationView (ShippingAddressView)
  ((f_value :initform nil)))

(JR.registerInterfaces (quote DeleteValidationView) (quote (ValidationComponentInterface )))

    
(defun DeleteValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'DeleteValidationView)))
    (DeleteValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun DeleteValidationView.jinit_1 (this l_transformInfoInterface)
  (let (l_httpTransformInfoInterface)
    (cl-block jreturn
        (progn (JR.superInit "ShippingAddressView" 1 this l_transformInfoInterface)
     nil)
        (setf l_httpTransformInfoInterface (jm_getTransformInfoInterface_0 this))
        (setf (JR.lexicalField this 'f_value) (jm_getParameter_1 (jm_getRequest_0 (jm_getPageContext_0 l_httpTransformInfoInterface)) (StreetAddressData.jstatic_ID)))))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this DeleteValidationView))
  (let (l_billingAddressesEntity)
    (cl-block jreturn
        (if (not (null (jm_getUserName_0 (jm_getWeblisketSession_0 this))))
            (progn
            (cl-return-from jreturn nil)))
        (setf l_billingAddressesEntity (ShippingAddressesEntity.jnew_1 (jm_getUserName_0 (jm_getWeblisketSession_0 this))))
        (setf (JR.lexicalField this 'f_streetAddress) (jm_get_1 l_billingAddressesEntity (JR.lexicalField this 'f_value)))
        (if (null (JR.lexicalField this 'f_streetAddress))
            (progn
            (cl-return-from jreturn nil)))
        (cl-return-from jreturn (jm_isValid_0 (JR.lexicalField this 'f_streetAddress))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this DeleteValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_validationInfo_0 (JR.lexicalField this 'f_streetAddress))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this DeleteValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this DeleteValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this DeleteValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote ShippingAddressView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "DeleteValidationView" "ShippingAddressView")
(JR.inheritStatics "DeleteValidationView" "ValidationComponentInterface")


(JR.classPackage "DeleteValidationView" "views.generic.address.shipping")

