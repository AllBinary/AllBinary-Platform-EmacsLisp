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

(defclass Order (JObject)
  ((f_basket :initform nil)
   (f_paymentMethod :initform nil)
   (f_shippingType :initform nil)
   (f_storeName :initform nil)
   (f_special :initform nil)
   (f_id :initform nil)
   (f_userComment :initform nil)
   (f_userCancelComment :initform nil)
   (f_storeComment :initform nil)
   (f_storeCancelComment :initform nil)))

(JR.registerInterfaces (quote Order) (quote (OrderInterface Serializable )))

    
(defun Order.jnew_1 (l_basket)
  (let ((this (make-instance 'Order)))
    (Order.jinit_1 this l_basket)
    this))

(defun Order.jinit_1 (this l_basket)
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basket) l_basket)
        (setf (JR.lexicalField this 'f_id) nil)
        (setf (JR.lexicalField this 'f_shippingType) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
  this)

    
(defun Order.jnew_6 (l_storeName l_basket l_id l_shippingType l_special l_paymentMethod)
  (let ((this (make-instance 'Order)))
    (Order.jinit_6 this l_storeName l_basket l_id l_shippingType l_special l_paymentMethod)
    this))

(defun Order.jinit_6 (this l_storeName l_basket l_id l_shippingType l_special l_paymentMethod)
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeName) l_storeName)
        (setf (JR.lexicalField this 'f_basket) l_basket)
        (setf (JR.lexicalField this 'f_id) l_id)
        (setf (JR.lexicalField this 'f_shippingType) l_shippingType)
        (setf (JR.lexicalField this 'f_special) l_special)
        (setf (JR.lexicalField this 'f_paymentMethod) l_paymentMethod)))
  this)

    
(unless (fboundp 'jm_isIdValid_0) (cl-defgeneric jm_isIdValid_0 (this)))
(cl-defmethod jm_isIdValid_0 ((this Order))
  (let ()
    (cl-block jreturn
        (if (or (or (or (null (jm_getId_0 this)) (= (JR.compareTo (jm_getId_0 this) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) 0)) (> (length (jm_getId_0 this)) (OrderHistoryData.jstatic_MAXIDLEN))) (not (jm_isNumber_1 (StringValidationUtil.jm_getInstance_0) (jm_getId_0 this))))
            (progn
            (cl-return-from jreturn nil)))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this Order))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_getIdValidationInfo_0) (cl-defgeneric jm_getIdValidationInfo_0 (this)))
(cl-defmethod jm_getIdValidationInfo_0 ((this Order))
  (let (l_EMPTY_STRING)
    (cl-block jreturn
        (setf l_EMPTY_STRING (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (if (or (or (or (null (jm_getId_0 this)) (= (JR.compareTo (jm_getId_0 this) l_EMPTY_STRING) 0)) (> (length (jm_getId_0 this)) (OrderHistoryData.jstatic_MAXIDLEN))) (not (jm_isNumber_1 (StringValidationUtil.jm_getInstance_0) (jm_getId_0 this))))
            (progn
            (cl-return-from jreturn (JR.concat (JR.concat "Please enter a valid order Id < " (JR.str (OrderHistoryData.jstatic_MAXIDLEN))) " digits in length.<br>"))))
        (cl-return-from jreturn l_EMPTY_STRING))))

    
(unless (fboundp 'jm_setShippingMethod_1) (cl-defgeneric jm_setShippingMethod_1 (this p1)))
(cl-defmethod jm_setShippingMethod_1 ((this Order) l_shippingType)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_shippingType) l_shippingType))))

    
(unless (fboundp 'jm_setPaymentMethod_1) (cl-defgeneric jm_setPaymentMethod_1 (this p1)))
(cl-defmethod jm_setPaymentMethod_1 ((this Order) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_paymentMethod) l_value))))

    
(unless (fboundp 'jm_setSpecial_1) (cl-defgeneric jm_setSpecial_1 (this p1)))
(cl-defmethod jm_setSpecial_1 ((this Order) l_special)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_special) l_special))))

    
(unless (fboundp 'jm_setId_1) (cl-defgeneric jm_setId_1 (this p1)))
(cl-defmethod jm_setId_1 ((this Order) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) l_value))))

    
(unless (fboundp 'jm_setStoreName_1) (cl-defgeneric jm_setStoreName_1 (this p1)))
(cl-defmethod jm_setStoreName_1 ((this Order) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeName) l_value))))

    
(unless (fboundp 'jm_setUserComments_1) (cl-defgeneric jm_setUserComments_1 (this p1)))
(cl-defmethod jm_setUserComments_1 ((this Order) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userComment) l_value))))

    
(unless (fboundp 'jm_setUserCancelComments_1) (cl-defgeneric jm_setUserCancelComments_1 (this p1)))
(cl-defmethod jm_setUserCancelComments_1 ((this Order) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userCancelComment) l_value))))

    
(unless (fboundp 'jm_setStoreComments_1) (cl-defgeneric jm_setStoreComments_1 (this p1)))
(cl-defmethod jm_setStoreComments_1 ((this Order) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeComment) l_value))))

    
(unless (fboundp 'jm_setStoreCancelComments_1) (cl-defgeneric jm_setStoreCancelComments_1 (this p1)))
(cl-defmethod jm_setStoreCancelComments_1 ((this Order) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeCancelComment) l_value))))

    
(unless (fboundp 'jm_getBasket_0) (cl-defgeneric jm_getBasket_0 (this)))
(cl-defmethod jm_getBasket_0 ((this Order))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basket)))))

    
(unless (fboundp 'jm_getShippingMethod_0) (cl-defgeneric jm_getShippingMethod_0 (this)))
(cl-defmethod jm_getShippingMethod_0 ((this Order))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_shippingType)))))

    
(unless (fboundp 'jm_getPaymentMethod_0) (cl-defgeneric jm_getPaymentMethod_0 (this)))
(cl-defmethod jm_getPaymentMethod_0 ((this Order))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_paymentMethod)))))

    
(unless (fboundp 'jm_getSpecial_0) (cl-defgeneric jm_getSpecial_0 (this)))
(cl-defmethod jm_getSpecial_0 ((this Order))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_special)))))

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this Order))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_id)))))

    
(unless (fboundp 'jm_getStoreName_0) (cl-defgeneric jm_getStoreName_0 (this)))
(cl-defmethod jm_getStoreName_0 ((this Order))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_storeName)))))

    
(unless (fboundp 'jm_getUserComments_0) (cl-defgeneric jm_getUserComments_0 (this)))
(cl-defmethod jm_getUserComments_0 ((this Order))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userComment)))))

    
(unless (fboundp 'jm_getUserCancelComments_0) (cl-defgeneric jm_getUserCancelComments_0 (this)))
(cl-defmethod jm_getUserCancelComments_0 ((this Order))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userCancelComment)))))

    
(unless (fboundp 'jm_getStoreComments_0) (cl-defgeneric jm_getStoreComments_0 (this)))
(cl-defmethod jm_getStoreComments_0 ((this Order))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_storeComment)))))

    
(unless (fboundp 'jm_getStoreCancelComments_0) (cl-defgeneric jm_getStoreCancelComments_0 (this)))
(cl-defmethod jm_getStoreCancelComments_0 ((this Order))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_storeCancelComment)))))

    
(unless (fboundp 'jm_reviewOrder_1) (cl-defgeneric jm_reviewOrder_1 (this p1)))
(cl-defmethod jm_reviewOrder_1 ((this Order) l_paymentMethod)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn "Create your own Order.reviewOrder"))))

    
(unless (fboundp 'jm_viewOrder_1) (cl-defgeneric jm_viewOrder_1 (this p1)))
(cl-defmethod jm_viewOrder_1 ((this Order) l_paymentMethod)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn "Create your own Order.viewOrder"))))

    
(unless (fboundp 'jm_emailOrder_3) (cl-defgeneric jm_emailOrder_3 (this p1 p2 p3)))
(cl-defmethod jm_emailOrder_3 ((this Order) l_userName l_paymentMethod l_storeFrontInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn "Create your own Order.emailOrder"))))

    
(unless (fboundp 'jm_toHashMapOrder_0) (cl-defgeneric jm_toHashMapOrder_0 (this)))
(cl-defmethod jm_toHashMapOrder_0 ((this Order))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (PaymentData.jstatic_METHOD) (JR.lexicalField this 'f_paymentMethod))
        (jm_put_2 l_hashMap (ShippingMethodData.jstatic_NAME) (JR.lexicalField this 'f_shippingType))
        (jm_put_2 l_hashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) (JR.lexicalField this 'f_storeName))
        (jm_put_2 l_hashMap (slot-value (EntryData.jm_getInstance_0) 'f_SPECIAL) (JR.lexicalField this 'f_special))
        (jm_put_2 l_hashMap (OrderData.jstatic_ID) (JR.lexicalField this 'f_id))
        (jm_put_2 l_hashMap (OrderData.jstatic_CUSTOMERCOMMENT) (JR.lexicalField this 'f_userComment))
        (jm_put_2 l_hashMap (OrderData.jstatic_CUSTOMERCANCELCOMMENT) (JR.lexicalField this 'f_userCancelComment))
        (jm_put_2 l_hashMap (OrderData.jstatic_STORECOMMENT) (JR.lexicalField this 'f_storeComment))
        (jm_put_2 l_hashMap (OrderData.jstatic_STORECANCELCOMMENT) (JR.lexicalField this 'f_storeCancelComment))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this Order) l_document)
  (let (l_hashMap l_keySet l_keyArray l_size l_node l_name l_value l_i)
    (cl-block jreturn
        (setf l_hashMap (jm_toHashMapOrder_0 this))
        (setf l_keySet (jm_keySet_0 l_hashMap))
        (setf l_keyArray (jm_toArray_0 l_keySet))
        (setf l_size (length l_keyArray))
        (setf l_node (jm_createElement_1 l_document (OrderData.jstatic_ORDER)))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_name (aref l_keyArray l_i))
            (setf l_value (jm_get_1 l_hashMap l_name))
            (setf l_value (jm_getNonNull_1 (StringUtil.jm_getInstance_0) l_value))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document l_name l_value)))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "Order" "OrderInterface")
(JR.inheritStatics "Order" "Serializable")


(JR.classPackage "Order" "org.allbinary.business.user.commerce.inventory.order")

