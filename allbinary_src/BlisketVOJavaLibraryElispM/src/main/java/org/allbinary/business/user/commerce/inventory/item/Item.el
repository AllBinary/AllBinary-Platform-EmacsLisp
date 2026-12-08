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

(defclass Item (BasicItem)
  ((f_group :initform nil)
   (f_tax :initform nil)
   (f_shippingType :initform nil)
   (f_shippingCost :initform nil)
   (f_shippedDate :initform nil)
   (f_shippingAddress :initform nil)
   (f_special :initform nil)))

(JR.registerInterfaces (quote Item) (quote (OrderItemInterface )))

    
(defun Item.jnew_1 (l_itemHashMap)
  (let ((this (make-instance 'Item)))
    (Item.jinit_1 this l_itemHashMap)
    this))

(defun Item.jinit_1 (this l_itemHashMap)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicItem" 1 this l_itemHashMap)
    
    
    
    
    
    
     nil)
        (jm_setData_1 this l_itemHashMap)))
  this)

    
(defun Item.jnew_0 ()
  (let ((this (make-instance 'Item)))
    (Item.jinit_0 this)
    this))

(defun Item.jinit_0 (this)
  (JR.superInit "BasicItem" 0 this)
    
    
    
    
    
    
    
  (let (l_EMPTY)
    (cl-block jreturn
        (setf l_EMPTY (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (setf (JR.lexicalField this 'f_group) l_EMPTY)
        (setf (JR.lexicalField this 'f_tax) l_EMPTY)
        (setf (JR.lexicalField this 'f_shippingType) l_EMPTY)
        (setf (JR.lexicalField this 'f_shippingCost) l_EMPTY)
        (setf (JR.lexicalField this 'f_shippingAddress) (StreetAddress.jnew_0))))
  this)

    
(unless (fboundp 'jm_setData_1) (cl-defgeneric jm_setData_1 (this p1)))
(cl-defmethod jm_setData_1 ((this Item) l_itemHashMap)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_group) (jm_get_1 l_itemHashMap (ShippingMethodData.jstatic_GROUP)))
        (setf (JR.lexicalField this 'f_tax) (jm_get_1 l_itemHashMap (OrderHistoryData.jstatic_TAX)))
        (setf (JR.lexicalField this 'f_shippingType) (jm_get_1 l_itemHashMap (ShippingMethodData.jstatic_NAME)))
        (setf (JR.lexicalField this 'f_shippingCost) (jm_get_1 l_itemHashMap (ShippingMethodData.jstatic_COST)))
        (setf (JR.lexicalField this 'f_shippedDate) (jm_get_1 l_itemHashMap (OrderHistoryData.jstatic_SHIPPEDDATE)))
        (jm_put_2 l_itemHashMap (StreetAddressData.jstatic_NAME) (jm_get_1 l_itemHashMap (ShippingAddressData.jstatic_NAME)))
        (jm_put_2 l_itemHashMap (StreetAddressData.jstatic_STREET) (jm_get_1 l_itemHashMap (ShippingAddressData.jstatic_STREET)))
        (jm_put_2 l_itemHashMap (StreetAddressData.jstatic_CITY) (jm_get_1 l_itemHashMap (ShippingAddressData.jstatic_CITY)))
        (jm_put_2 l_itemHashMap (StreetAddressData.jstatic_STATE) (jm_get_1 l_itemHashMap (ShippingAddressData.jstatic_STATE)))
        (jm_put_2 l_itemHashMap (StreetAddressData.jstatic_CODE) (jm_get_1 l_itemHashMap (ShippingAddressData.jstatic_CODE)))
        (jm_put_2 l_itemHashMap (StreetAddressData.jstatic_COUNTRY) (jm_get_1 l_itemHashMap (ShippingAddressData.jstatic_COUNTRY)))
        (setf (JR.lexicalField this 'f_shippingAddress) (StreetAddress.jnew_1 l_itemHashMap)))))

    
(unless (fboundp 'jm_setGroup_1) (cl-defgeneric jm_setGroup_1 (this p1)))
(cl-defmethod jm_setGroup_1 ((this Item) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_group) l_value))))

    
(unless (fboundp 'jm_setTax_1) (cl-defgeneric jm_setTax_1 (this p1)))
(cl-defmethod jm_setTax_1 ((this Item) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_tax) l_value))))

    
(unless (fboundp 'jm_setShippingType_1) (cl-defgeneric jm_setShippingType_1 (this p1)))
(cl-defmethod jm_setShippingType_1 ((this Item) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_shippingType) l_value))))

    
(unless (fboundp 'jm_setShippingCost_1) (cl-defgeneric jm_setShippingCost_1 (this p1)))
(cl-defmethod jm_setShippingCost_1 ((this Item) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_shippingCost) l_value))))

    
(unless (fboundp 'jm_setShippingAddress_1) (cl-defgeneric jm_setShippingAddress_1 (this p1)))
(cl-defmethod jm_setShippingAddress_1 ((this Item) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_shippingAddress) l_value))))

    
(unless (fboundp 'jm_setSpecial_1) (cl-defgeneric jm_setSpecial_1 (this p1)))
(cl-defmethod jm_setSpecial_1 ((this Item) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_special) l_value))))

    
(unless (fboundp 'jm_getGroup_0) (cl-defgeneric jm_getGroup_0 (this)))
(cl-defmethod jm_getGroup_0 ((this Item))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_group)))))

    
(unless (fboundp 'jm_getTax_0) (cl-defgeneric jm_getTax_0 (this)))
(cl-defmethod jm_getTax_0 ((this Item))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_tax)))))

    
(unless (fboundp 'jm_getShippingType_0) (cl-defgeneric jm_getShippingType_0 (this)))
(cl-defmethod jm_getShippingType_0 ((this Item))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_shippingType)))))

    
(unless (fboundp 'jm_getShippingCost_0) (cl-defgeneric jm_getShippingCost_0 (this)))
(cl-defmethod jm_getShippingCost_0 ((this Item))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_shippingCost)))))

    
(unless (fboundp 'jm_getShippingAddress_0) (cl-defgeneric jm_getShippingAddress_0 (this)))
(cl-defmethod jm_getShippingAddress_0 ((this Item))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_shippingAddress)))))

    
(unless (fboundp 'jm_getSpecial_0) (cl-defgeneric jm_getSpecial_0 (this)))
(cl-defmethod jm_getSpecial_0 ((this Item))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_special)))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this Item))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (JR.superCall (quote BasicItem) (function jm_toHashMap_0) this))
        (jm_put_2 l_hashMap (ShippingMethodData.jstatic_GROUP) (JR.lexicalField this 'f_group))
        (jm_put_2 l_hashMap (OrderHistoryData.jstatic_TAX) (JR.lexicalField this 'f_tax))
        (jm_put_2 l_hashMap (ShippingMethodData.jstatic_NAME) (JR.lexicalField this 'f_shippingType))
        (jm_put_2 l_hashMap (ShippingMethodData.jstatic_COST) (JR.lexicalField this 'f_shippingCost))
        (jm_put_2 l_hashMap (OrderHistoryData.jstatic_SHIPPEDDATE) (JR.lexicalField this 'f_shippedDate))
        (jm_put_2 l_hashMap (slot-value (EntryData.jm_getInstance_0) 'f_SPECIAL) (JR.lexicalField this 'f_special))
        (cl-return-from jreturn l_hashMap))))
(JR.inheritStatics "Item" "BasicItem")
(JR.inheritStatics "Item" "OrderItemInterface")


(JR.classPackage "Item" "org.allbinary.business.user.commerce.inventory.item")

