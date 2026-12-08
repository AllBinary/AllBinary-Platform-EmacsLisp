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
;;;; package org.allbinary.business.user.commerce.inventory.order

(defclass OrderInterface (JObject)
  ())

(defun OrderInterface.jnew_0 ()
  (let ((this (make-instance 'OrderInterface)))
    (OrderInterface.jinit_0 this)
    this))

(defun OrderInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setShippingMethod_1) (cl-defgeneric jm_setShippingMethod_1 (this p1)))
(cl-defmethod jm_setShippingMethod_1 ((this OrderInterface) l_shippingType)
  (JR.throw (JR.newException "AbstractMethodError" "setShippingMethod")))

    
(unless (fboundp 'jm_setPaymentMethod_1) (cl-defgeneric jm_setPaymentMethod_1 (this p1)))
(cl-defmethod jm_setPaymentMethod_1 ((this OrderInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setPaymentMethod")))

    
(unless (fboundp 'jm_setSpecial_1) (cl-defgeneric jm_setSpecial_1 (this p1)))
(cl-defmethod jm_setSpecial_1 ((this OrderInterface) l_special)
  (JR.throw (JR.newException "AbstractMethodError" "setSpecial")))

    
(unless (fboundp 'jm_setStoreName_1) (cl-defgeneric jm_setStoreName_1 (this p1)))
(cl-defmethod jm_setStoreName_1 ((this OrderInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setStoreName")))

    
(unless (fboundp 'jm_setUserComments_1) (cl-defgeneric jm_setUserComments_1 (this p1)))
(cl-defmethod jm_setUserComments_1 ((this OrderInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setUserComments")))

    
(unless (fboundp 'jm_setUserCancelComments_1) (cl-defgeneric jm_setUserCancelComments_1 (this p1)))
(cl-defmethod jm_setUserCancelComments_1 ((this OrderInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setUserCancelComments")))

    
(unless (fboundp 'jm_setStoreComments_1) (cl-defgeneric jm_setStoreComments_1 (this p1)))
(cl-defmethod jm_setStoreComments_1 ((this OrderInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setStoreComments")))

    
(unless (fboundp 'jm_setStoreCancelComments_1) (cl-defgeneric jm_setStoreCancelComments_1 (this p1)))
(cl-defmethod jm_setStoreCancelComments_1 ((this OrderInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setStoreCancelComments")))

    
(unless (fboundp 'jm_getBasket_0) (cl-defgeneric jm_getBasket_0 (this)))
(cl-defmethod jm_getBasket_0 ((this OrderInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getBasket")))

    
(unless (fboundp 'jm_getShippingMethod_0) (cl-defgeneric jm_getShippingMethod_0 (this)))
(cl-defmethod jm_getShippingMethod_0 ((this OrderInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getShippingMethod")))

    
(unless (fboundp 'jm_getPaymentMethod_0) (cl-defgeneric jm_getPaymentMethod_0 (this)))
(cl-defmethod jm_getPaymentMethod_0 ((this OrderInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPaymentMethod")))

    
(unless (fboundp 'jm_getSpecial_0) (cl-defgeneric jm_getSpecial_0 (this)))
(cl-defmethod jm_getSpecial_0 ((this OrderInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSpecial")))

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this OrderInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getId")))

    
(unless (fboundp 'jm_getStoreName_0) (cl-defgeneric jm_getStoreName_0 (this)))
(cl-defmethod jm_getStoreName_0 ((this OrderInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getStoreName")))

    
(unless (fboundp 'jm_getUserComments_0) (cl-defgeneric jm_getUserComments_0 (this)))
(cl-defmethod jm_getUserComments_0 ((this OrderInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getUserComments")))

    
(unless (fboundp 'jm_getUserCancelComments_0) (cl-defgeneric jm_getUserCancelComments_0 (this)))
(cl-defmethod jm_getUserCancelComments_0 ((this OrderInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getUserCancelComments")))

    
(unless (fboundp 'jm_getStoreComments_0) (cl-defgeneric jm_getStoreComments_0 (this)))
(cl-defmethod jm_getStoreComments_0 ((this OrderInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getStoreComments")))

    
(unless (fboundp 'jm_getStoreCancelComments_0) (cl-defgeneric jm_getStoreCancelComments_0 (this)))
(cl-defmethod jm_getStoreCancelComments_0 ((this OrderInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getStoreCancelComments")))


(JR.classPackage "OrderInterface" "org.allbinary.business.user.commerce.inventory.order")

