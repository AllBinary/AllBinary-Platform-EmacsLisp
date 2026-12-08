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
;;;; package org.allbinary.business.user.commerce.inventory.item

(defclass OrderItemInterface (JObject)
  ())

(JR.registerInterfaces (quote OrderItemInterface) (quote (ItemInterface )))

(defun OrderItemInterface.jnew_0 ()
  (let ((this (make-instance 'OrderItemInterface)))
    (OrderItemInterface.jinit_0 this)
    this))

(defun OrderItemInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setGroup_1) (cl-defgeneric jm_setGroup_1 (this p1)))
(cl-defmethod jm_setGroup_1 ((this OrderItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setGroup")))

    
(unless (fboundp 'jm_setTax_1) (cl-defgeneric jm_setTax_1 (this p1)))
(cl-defmethod jm_setTax_1 ((this OrderItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTax")))

    
(unless (fboundp 'jm_setShippingType_1) (cl-defgeneric jm_setShippingType_1 (this p1)))
(cl-defmethod jm_setShippingType_1 ((this OrderItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setShippingType")))

    
(unless (fboundp 'jm_setShippingCost_1) (cl-defgeneric jm_setShippingCost_1 (this p1)))
(cl-defmethod jm_setShippingCost_1 ((this OrderItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setShippingCost")))

    
(unless (fboundp 'jm_setShippingAddress_1) (cl-defgeneric jm_setShippingAddress_1 (this p1)))
(cl-defmethod jm_setShippingAddress_1 ((this OrderItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setShippingAddress")))

    
(unless (fboundp 'jm_setSpecial_1) (cl-defgeneric jm_setSpecial_1 (this p1)))
(cl-defmethod jm_setSpecial_1 ((this OrderItemInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setSpecial")))

    
(unless (fboundp 'jm_getGroup_0) (cl-defgeneric jm_getGroup_0 (this)))
(cl-defmethod jm_getGroup_0 ((this OrderItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getGroup")))

    
(unless (fboundp 'jm_getTax_0) (cl-defgeneric jm_getTax_0 (this)))
(cl-defmethod jm_getTax_0 ((this OrderItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTax")))

    
(unless (fboundp 'jm_getShippingType_0) (cl-defgeneric jm_getShippingType_0 (this)))
(cl-defmethod jm_getShippingType_0 ((this OrderItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getShippingType")))

    
(unless (fboundp 'jm_getShippingCost_0) (cl-defgeneric jm_getShippingCost_0 (this)))
(cl-defmethod jm_getShippingCost_0 ((this OrderItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getShippingCost")))

    
(unless (fboundp 'jm_getShippingAddress_0) (cl-defgeneric jm_getShippingAddress_0 (this)))
(cl-defmethod jm_getShippingAddress_0 ((this OrderItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getShippingAddress")))

    
(unless (fboundp 'jm_getSpecial_0) (cl-defgeneric jm_getSpecial_0 (this)))
(cl-defmethod jm_getSpecial_0 ((this OrderItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSpecial")))
(JR.inheritStatics "OrderItemInterface" "ItemInterface")


(JR.classPackage "OrderItemInterface" "org.allbinary.business.user.commerce.inventory.item")

