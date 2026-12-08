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
;;;; package views.generic.address.billing

(defclass ValidationView (BillingAddressesView)
  ())

(JR.registerInterfaces (quote ValidationView) (quote (ValidationComponentInterface )))

    
(defun ValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'ValidationView)))
    (ValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun ValidationView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BillingAddressesView" 1 this l_transformInfoInterface) nil)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this ValidationView))
  (let (l_billingAddressesEntity)
    (cl-block jreturn
        (setf l_billingAddressesEntity (BillingAddressesEntity.jnew_1 (jm_getUserName_0 (jm_getWeblisketSession_0 this))))
        (setf (JR.lexicalField this 'f_streetAddresses) (jm_get_0 l_billingAddressesEntity))
        (if (null (JR.lexicalField this 'f_streetAddresses))
            (progn
            (cl-return-from jreturn nil)))
        (if (< (jm_size_0 (JR.lexicalField this 'f_streetAddresses)) 1)
            (progn
            (cl-return-from jreturn nil)))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this ValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn "No Billing Addresses to display.<br />"))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this ValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this ValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this ValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote BillingAddressesView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "ValidationView" "BillingAddressesView")
(JR.inheritStatics "ValidationView" "ValidationComponentInterface")


(JR.classPackage "ValidationView" "views.generic.address.billing")

