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

(defclass ValidationView (ShippingAddressesView)
  ())

(JR.registerInterfaces (quote ValidationView) (quote (ValidationComponentInterface )))

    
(defun ValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'ValidationView)))
    (ValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun ValidationView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ShippingAddressesView" 1 this l_transformInfoInterface) nil)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this ValidationView))
  (let (l_billingAddressesEntity l_size l_streetAddress l_index)
    (cl-block jreturn
        (setf l_billingAddressesEntity (ShippingAddressesEntity.jnew_1 (jm_getUserName_0 (jm_getWeblisketSession_0 this))))
        (setf (JR.lexicalField this 'f_streetAddressList) (jm_get_0 l_billingAddressesEntity))
        (if (null (JR.lexicalField this 'f_streetAddressList))
            (progn
            (cl-return-from jreturn nil)))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_streetAddressList)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_streetAddress (jm_get_1 (JR.lexicalField this 'f_streetAddressList) l_index))
            (if (eq (jm_isValid_0 l_streetAddress) nil)
                (progn
                (jm_remove_1 (JR.lexicalField this 'f_streetAddressList) l_streetAddress))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (if (< (jm_size_0 (JR.lexicalField this 'f_streetAddressList)) 1)
            (progn
            (cl-return-from jreturn nil)))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this ValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn "No Shipping Addresses to display.<br />"))))

    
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
        (cl-return-from jreturn (JR.superCall (quote ShippingAddressesView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "ValidationView" "ShippingAddressesView")
(JR.inheritStatics "ValidationView" "ValidationComponentInterface")


(JR.classPackage "ValidationView" "views.generic.address.shipping")

