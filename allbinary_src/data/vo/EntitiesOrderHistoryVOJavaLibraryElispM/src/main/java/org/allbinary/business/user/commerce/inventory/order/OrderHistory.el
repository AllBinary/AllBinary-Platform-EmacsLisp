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

(defclass OrderHistory (Order)
  ((f_userName :initform nil)
   (f_shippingAddress :initform nil)
   (f_billingAddress :initform nil)
   (f_payment :initform nil)
   (f_shipDate :initform nil)
   (f_orderDate :initform nil)
   (f_transDate :initform nil)
   (f_cancelDate :initform nil)
   (f_status :initform nil)
   (f_subTotal :initform nil)
   (f_shippingCost :initform nil)
   (f_taxes :initform nil)
   (f_total :initform nil)))

(JR.registerInterfaces (quote OrderHistory) (quote (OrderHistoryInterface )))

    
(defun OrderHistory.jnew_1 (l_basketInterface)
  (let ((this (make-instance 'OrderHistory)))
    (OrderHistory.jinit_1 this l_basketInterface)
    this))

(defun OrderHistory.jinit_1 (this l_basketInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Order" 1 this l_basketInterface)
    
    
    
    
    
    
    
    
    
    
    
    
     nil)))
  this)

    
(defun OrderHistory.jnew_2 (l_basketInterface l_orderHistory)
  (let ((this (make-instance 'OrderHistory)))
    (OrderHistory.jinit_2 this l_basketInterface l_orderHistory)
    this))

(defun OrderHistory.jinit_2 (this l_basketInterface l_orderHistory)
  (JR.overload (list
    (list (function OrderHistory.jinit_2__1) (list "?" "L:BasketInterface" "L:OrderHistory"))
    (list (function OrderHistory.jinit_2__2) (list "?" "L:BasketInterface" "L:HashMap"))) this l_basketInterface l_orderHistory))

(defun OrderHistory.jinit_2__1 (this l_basketInterface l_orderHistory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Order" 6 this (jm_getStoreName_0 l_orderHistory) l_basketInterface (jm_getId_0 l_orderHistory) (jm_getShippingMethod_0 l_orderHistory) (jm_getSpecial_0 l_orderHistory) (jm_getPaymentMethod_0 l_orderHistory))
    
    
    
    
    
    
    
    
    
    
    
    
     nil)
        (setf (JR.lexicalField this 'f_userName) (jm_getUserName_0 l_orderHistory))
        (setf (JR.lexicalField this 'f_shippingAddress) (jm_getShippingAddress_0 l_orderHistory))
        (setf (JR.lexicalField this 'f_billingAddress) (jm_getBillingAddress_0 l_orderHistory))
        (setf (JR.lexicalField this 'f_payment) (jm_getPaymentInfo_0 l_orderHistory))
        (setf (JR.lexicalField this 'f_shipDate) (jm_getShipDate_0 l_orderHistory))
        (setf (JR.lexicalField this 'f_orderDate) (jm_getOrderDate_0 l_orderHistory))
        (setf (JR.lexicalField this 'f_transDate) (jm_getTransDate_0 l_orderHistory))
        (setf (JR.lexicalField this 'f_cancelDate) (jm_getCancelDate_0 l_orderHistory))
        (setf (JR.lexicalField this 'f_status) (jm_getStatus_0 l_orderHistory))
        (setf (JR.lexicalField this 'f_subTotal) (jm_getSubTotal_0 l_orderHistory))
        (setf (JR.lexicalField this 'f_shippingCost) (jm_getShippingCost_0 l_orderHistory))
        (setf (JR.lexicalField this 'f_taxes) (jm_getTaxes_0 l_orderHistory))
        (setf (JR.lexicalField this 'f_total) (jm_getTotal_0 l_orderHistory))
        (JR.superCall (quote Order) (function jm_setUserComments_1) this (jm_getUserComments_0 l_orderHistory))
        (JR.superCall (quote Order) (function jm_setUserCancelComments_1) this (jm_getUserCancelComments_0 l_orderHistory))
        (JR.superCall (quote Order) (function jm_setStoreComments_1) this (jm_getStoreComments_0 l_orderHistory))
        (JR.superCall (quote Order) (function jm_setStoreCancelComments_1) this (jm_getStoreCancelComments_0 l_orderHistory))))
  this)

    
(defun OrderHistory.jinit_2__2 (this l_basketInterface l_orderHistoryHashMap)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Order" 6 this (jm_get_1 l_orderHistoryHashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)) l_basketInterface (jm_get_1 l_orderHistoryHashMap (OrderData.jstatic_ID)) (jm_get_1 l_orderHistoryHashMap (ShippingMethodData.jstatic_NAME)) (jm_get_1 l_orderHistoryHashMap (slot-value (EntryData.jm_getInstance_0) 'f_SPECIAL)) (jm_get_1 l_orderHistoryHashMap (PaymentData.jstatic_METHOD)))
    
    
    
    
    
    
    
    
    
    
    
    
     nil)
        (setf (JR.lexicalField this 'f_shippingAddress) (StreetAddress.jnew_6 (jm_get_1 l_orderHistoryHashMap (ShippingAddressData.jstatic_NAME)) (jm_get_1 l_orderHistoryHashMap (ShippingAddressData.jstatic_STREET)) (jm_get_1 l_orderHistoryHashMap (ShippingAddressData.jstatic_CITY)) (jm_get_1 l_orderHistoryHashMap (ShippingAddressData.jstatic_STATE)) (jm_get_1 l_orderHistoryHashMap (ShippingAddressData.jstatic_CODE)) (jm_get_1 l_orderHistoryHashMap (ShippingAddressData.jstatic_COUNTRY))))
        (setf (JR.lexicalField this 'f_billingAddress) (StreetAddress.jnew_6 (jm_get_1 l_orderHistoryHashMap (BillingAddressData.jstatic_NAME)) (jm_get_1 l_orderHistoryHashMap (BillingAddressData.jstatic_STREET)) (jm_get_1 l_orderHistoryHashMap (BillingAddressData.jstatic_CITY)) (jm_get_1 l_orderHistoryHashMap (BillingAddressData.jstatic_STATE)) (jm_get_1 l_orderHistoryHashMap (BillingAddressData.jstatic_CODE)) (jm_get_1 l_orderHistoryHashMap (BillingAddressData.jstatic_COUNTRY))))
        (setf (JR.lexicalField this 'f_payment) (Payment.jnew_1 l_orderHistoryHashMap))
        (setf (JR.lexicalField this 'f_userName) (jm_get_1 l_orderHistoryHashMap (UserData.jstatic_USERNAME)))
        (setf (JR.lexicalField this 'f_orderDate) (jm_get_1 l_orderHistoryHashMap (OrderHistoryData.jstatic_ORDERDATE)))
        (setf (JR.lexicalField this 'f_shipDate) (jm_get_1 l_orderHistoryHashMap (OrderHistoryData.jstatic_SHIPPEDDATE)))
        (setf (JR.lexicalField this 'f_transDate) (jm_get_1 l_orderHistoryHashMap (OrderHistoryData.jstatic_TRANSDATE)))
        (setf (JR.lexicalField this 'f_cancelDate) (jm_get_1 l_orderHistoryHashMap (OrderHistoryData.jstatic_CANCELDATE)))
        (setf (JR.lexicalField this 'f_status) (jm_get_1 l_orderHistoryHashMap (OrderHistoryData.jstatic_STATUS)))
        (setf (JR.lexicalField this 'f_subTotal) (Money.jnew_1 (jm_get_1 l_orderHistoryHashMap (OrderHistoryData.jstatic_SUBTOTAL))))
        (setf (JR.lexicalField this 'f_total) (Money.jnew_1 (jm_get_1 l_orderHistoryHashMap (OrderHistoryData.jstatic_TOTAL))))
        (setf (JR.lexicalField this 'f_shippingCost) (Money.jnew_1 (jm_get_1 l_orderHistoryHashMap (OrderHistoryData.jstatic_SHIPPINGCOST))))
        (setf (JR.lexicalField this 'f_taxes) (Money.jnew_1 (jm_get_1 l_orderHistoryHashMap (OrderHistoryData.jstatic_TAX))))
        (JR.superCall (quote Order) (function jm_setUserComments_1) this (jm_get_1 l_orderHistoryHashMap (OrderData.jstatic_CUSTOMERCOMMENT)))
        (JR.superCall (quote Order) (function jm_setUserCancelComments_1) this (jm_get_1 l_orderHistoryHashMap (OrderData.jstatic_CUSTOMERCANCELCOMMENT)))
        (JR.superCall (quote Order) (function jm_setStoreComments_1) this (jm_get_1 l_orderHistoryHashMap (OrderData.jstatic_STORECOMMENT)))
        (JR.superCall (quote Order) (function jm_setStoreCancelComments_1) this (jm_get_1 l_orderHistoryHashMap (OrderData.jstatic_STORECANCELCOMMENT)))))
  this)

    
(unless (fboundp 'jm_setUserName_1) (cl-defgeneric jm_setUserName_1 (this p1)))
(cl-defmethod jm_setUserName_1 ((this OrderHistory) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userName) l_value))))

    
(unless (fboundp 'jm_setDefaultShippingAddress_1) (cl-defgeneric jm_setDefaultShippingAddress_1 (this p1)))
(cl-defmethod jm_setDefaultShippingAddress_1 ((this OrderHistory) l_shippingAddress)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_shippingAddress) l_shippingAddress))))

    
(unless (fboundp 'jm_setBillingAddress_1) (cl-defgeneric jm_setBillingAddress_1 (this p1)))
(cl-defmethod jm_setBillingAddress_1 ((this OrderHistory) l_billingAddress)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_billingAddress) l_billingAddress))))

    
(unless (fboundp 'jm_setPaymentInfo_1) (cl-defgeneric jm_setPaymentInfo_1 (this p1)))
(cl-defmethod jm_setPaymentInfo_1 ((this OrderHistory) l_payment)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_payment) l_payment))))

    
(unless (fboundp 'jm_setShipDate_1) (cl-defgeneric jm_setShipDate_1 (this p1)))
(cl-defmethod jm_setShipDate_1 ((this OrderHistory) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_shipDate) l_value))))

    
(unless (fboundp 'jm_setOrderDate_1) (cl-defgeneric jm_setOrderDate_1 (this p1)))
(cl-defmethod jm_setOrderDate_1 ((this OrderHistory) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_orderDate) l_value))))

    
(unless (fboundp 'jm_setTransDate_1) (cl-defgeneric jm_setTransDate_1 (this p1)))
(cl-defmethod jm_setTransDate_1 ((this OrderHistory) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_transDate) l_value))))

    
(unless (fboundp 'jm_setCancelDate_1) (cl-defgeneric jm_setCancelDate_1 (this p1)))
(cl-defmethod jm_setCancelDate_1 ((this OrderHistory) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_cancelDate) l_value))))

    
(unless (fboundp 'jm_setStatus_1) (cl-defgeneric jm_setStatus_1 (this p1)))
(cl-defmethod jm_setStatus_1 ((this OrderHistory) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_status) l_value))))

    
(unless (fboundp 'jm_setSubTotal_1) (cl-defgeneric jm_setSubTotal_1 (this p1)))
(cl-defmethod jm_setSubTotal_1 ((this OrderHistory) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_subTotal) l_value))))

    
(unless (fboundp 'jm_setShippingCost_1) (cl-defgeneric jm_setShippingCost_1 (this p1)))
(cl-defmethod jm_setShippingCost_1 ((this OrderHistory) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_shippingCost) l_value))))

    
(unless (fboundp 'jm_setTaxes_1) (cl-defgeneric jm_setTaxes_1 (this p1)))
(cl-defmethod jm_setTaxes_1 ((this OrderHistory) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_taxes) l_value))))

    
(unless (fboundp 'jm_setTotal_1) (cl-defgeneric jm_setTotal_1 (this p1)))
(cl-defmethod jm_setTotal_1 ((this OrderHistory) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_total) l_value))))

    
(unless (fboundp 'jm_getUserName_0) (cl-defgeneric jm_getUserName_0 (this)))
(cl-defmethod jm_getUserName_0 ((this OrderHistory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userName)))))

    
(unless (fboundp 'jm_getShippingAddress_0) (cl-defgeneric jm_getShippingAddress_0 (this)))
(cl-defmethod jm_getShippingAddress_0 ((this OrderHistory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_shippingAddress)))))

    
(unless (fboundp 'jm_getBillingAddress_0) (cl-defgeneric jm_getBillingAddress_0 (this)))
(cl-defmethod jm_getBillingAddress_0 ((this OrderHistory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_billingAddress)))))

    
(unless (fboundp 'jm_getPaymentInfo_0) (cl-defgeneric jm_getPaymentInfo_0 (this)))
(cl-defmethod jm_getPaymentInfo_0 ((this OrderHistory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_payment)))))

    
(unless (fboundp 'jm_getShipDate_0) (cl-defgeneric jm_getShipDate_0 (this)))
(cl-defmethod jm_getShipDate_0 ((this OrderHistory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_shipDate)))))

    
(unless (fboundp 'jm_getOrderDate_0) (cl-defgeneric jm_getOrderDate_0 (this)))
(cl-defmethod jm_getOrderDate_0 ((this OrderHistory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_orderDate)))))

    
(unless (fboundp 'jm_getTransDate_0) (cl-defgeneric jm_getTransDate_0 (this)))
(cl-defmethod jm_getTransDate_0 ((this OrderHistory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_transDate)))))

    
(unless (fboundp 'jm_getCancelDate_0) (cl-defgeneric jm_getCancelDate_0 (this)))
(cl-defmethod jm_getCancelDate_0 ((this OrderHistory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_cancelDate)))))

    
(unless (fboundp 'jm_getStatus_0) (cl-defgeneric jm_getStatus_0 (this)))
(cl-defmethod jm_getStatus_0 ((this OrderHistory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_status)))))

    
(unless (fboundp 'jm_getSubTotal_0) (cl-defgeneric jm_getSubTotal_0 (this)))
(cl-defmethod jm_getSubTotal_0 ((this OrderHistory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_subTotal)))))

    
(unless (fboundp 'jm_getShippingCost_0) (cl-defgeneric jm_getShippingCost_0 (this)))
(cl-defmethod jm_getShippingCost_0 ((this OrderHistory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_shippingCost)))))

    
(unless (fboundp 'jm_getTaxes_0) (cl-defgeneric jm_getTaxes_0 (this)))
(cl-defmethod jm_getTaxes_0 ((this OrderHistory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_taxes)))))

    
(unless (fboundp 'jm_getTotal_0) (cl-defgeneric jm_getTotal_0 (this)))
(cl-defmethod jm_getTotal_0 ((this OrderHistory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_total)))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this OrderHistory))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (UserData.jstatic_USERNAME) (JR.lexicalField this 'f_userName))
        (jm_put_2 l_hashMap (OrderHistoryData.jstatic_ORDERDATE) (JR.lexicalField this 'f_orderDate))
        (jm_put_2 l_hashMap (OrderHistoryData.jstatic_SHIPPEDDATE) (JR.lexicalField this 'f_shipDate))
        (jm_put_2 l_hashMap (OrderHistoryData.jstatic_TRANSDATE) (JR.lexicalField this 'f_transDate))
        (jm_put_2 l_hashMap (OrderHistoryData.jstatic_CANCELDATE) (JR.lexicalField this 'f_cancelDate))
        (jm_put_2 l_hashMap (OrderHistoryData.jstatic_ORDERDATEFORMATTED) (jm_toString_0 (Date.jnew_1 (jm_longValue_0 (JR.lexicalField this 'f_orderDate)))))
        (jm_put_2 l_hashMap (OrderHistoryData.jstatic_SHIPPEDDATEFORMATTED) (jm_toString_0 (Date.jnew_1 (jm_longValue_0 (JR.lexicalField this 'f_shipDate)))))
        (jm_put_2 l_hashMap (OrderHistoryData.jstatic_TRANSDATEFORMATTED) (jm_toString_0 (Date.jnew_1 (jm_longValue_0 (JR.lexicalField this 'f_transDate)))))
        (jm_put_2 l_hashMap (OrderHistoryData.jstatic_CANCELDATEFORMATTED) (jm_toString_0 (Date.jnew_1 (jm_longValue_0 (JR.lexicalField this 'f_cancelDate)))))
        (jm_put_2 l_hashMap (OrderHistoryData.jstatic_STATUS) (JR.lexicalField this 'f_status))
        (jm_put_2 l_hashMap (OrderHistoryData.jstatic_SUBTOTAL) (jm_toString_0 (JR.lexicalField this 'f_subTotal)))
        (jm_put_2 l_hashMap (OrderHistoryData.jstatic_TOTAL) (jm_toString_0 (JR.lexicalField this 'f_total)))
        (jm_put_2 l_hashMap (OrderHistoryData.jstatic_SHIPPINGCOST) (jm_toString_0 (JR.lexicalField this 'f_shippingCost)))
        (jm_put_2 l_hashMap (OrderHistoryData.jstatic_TAX) (jm_toString_0 (JR.lexicalField this 'f_taxes)))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this OrderHistory) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let (l_hashMap l_keySet l_keyArray l_size l_node l_billingAddressNode l_shippingAddressNode l_name l_value l_i)
    (cl-block jreturn
        (setf l_hashMap (jm_toHashMap_0 this))
        (setf l_keySet (jm_keySet_0 l_hashMap))
        (setf l_keyArray (jm_toArray_0 l_keySet))
        (setf l_size (length l_keyArray))
        (setf l_node (jm_createElement_1 l_document (OrderHistoryData.jstatic_ORDERHISTORY)))
        (jm_appendChild_1 l_node (JR.superCall (quote Order) (function jm_toXmlNode_1) this l_document))
        (setf l_billingAddressNode (jm_createElement_1 l_document (BillingAddressData.jstatic_BILLINGADDRESS)))
        (jm_appendChild_1 l_billingAddressNode (jm_toXmlNode_1 (JR.lexicalField this 'f_billingAddress) l_document))
        (setf l_shippingAddressNode (jm_createElement_1 l_document (ShippingAddressData.jstatic_SHIPPINGADDRESS)))
        (jm_appendChild_1 l_shippingAddressNode (jm_toXmlNode_1 (JR.lexicalField this 'f_shippingAddress) l_document))
        (jm_appendChild_1 l_node l_billingAddressNode)
        (jm_appendChild_1 l_node l_shippingAddressNode)
        (jm_appendChild_1 l_node (jm_toXmlNode_1 (JR.lexicalField this 'f_payment) l_document))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_name (aref l_keyArray l_i))
            (setf l_value (jm_get_1 l_hashMap l_name))
            (setf l_value (jm_getNonNull_1 (StringUtil.jm_getInstance_0) l_value))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document l_name l_value)))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_node)))))

    
(unless (fboundp 'jm_getPaymentMethod_0) (cl-defgeneric jm_getPaymentMethod_0 (this)))
(cl-defmethod jm_getPaymentMethod_0 ((this OrderHistory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Order) (function jm_getPaymentMethod_0) this)))))
(JR.inheritStatics "OrderHistory" "Order")
(JR.inheritStatics "OrderHistory" "OrderHistoryInterface")


(JR.classPackage "OrderHistory" "org.allbinary.business.user.commerce.inventory.order")

