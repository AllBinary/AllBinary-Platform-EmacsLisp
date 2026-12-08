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

(defclass UpdateValidationView (ShippingAddressView)
  ())

(JR.registerInterfaces (quote UpdateValidationView) (quote (ValidationComponentInterface )))

    
(defun UpdateValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'UpdateValidationView)))
    (UpdateValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun UpdateValidationView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ShippingAddressView" 1 this l_transformInfoInterface) nil)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this UpdateValidationView))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_streetAddress) (StreetAddress.jnew_1 (jm_getRequest_0 this)))
        (if (eq (jm_isValid_0 (JR.lexicalField this 'f_streetAddress)) nil)
            (progn
            (cl-return-from jreturn nil)))
        (cl-return-from jreturn (jm_isValid_0 (JR.lexicalField this 'f_streetAddress))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this UpdateValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_validationInfo_0 (JR.lexicalField this 'f_streetAddress))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this UpdateValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this UpdateValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this UpdateValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote ShippingAddressView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "UpdateValidationView" "ShippingAddressView")
(JR.inheritStatics "UpdateValidationView" "ValidationComponentInterface")


(JR.classPackage "UpdateValidationView" "views.generic.address.shipping")

