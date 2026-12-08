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
;;;; package admin.taghelpers

(defclass UpdateOrderHelper (TagHelper)
  ((f_logUtil :initform nil)
   (f_request :initform nil)
   (f_entryId :initform nil)
   (f_orderId :initform nil)
   (f_userName :initform nil)
   (f_storeName :initform nil)
   (f_shipDate :initform nil)
   (f_orderDate :initform nil)
   (f_transDate :initform nil)
   (f_cancelDate :initform nil)
   (f_status :initform nil)
   (f_paymentMethod :initform nil)
   (f_name :initform nil)
   (f_type :initform nil)
   (f_expiration :initform nil)
   (f_number :initform nil)
   (f_encryption :initform nil)
   (f_billingName :initform nil)
   (f_billingStreet :initform nil)
   (f_billingCity :initform nil)
   (f_billingState :initform nil)
   (f_billingCode :initform nil)
   (f_billingCountry :initform nil)
   (f_shippingName :initform nil)
   (f_shippingStreet :initform nil)
   (f_shippingCity :initform nil)
   (f_shippingState :initform nil)
   (f_shippingCode :initform nil)
   (f_shippingCountry :initform nil)
   (f_shippingMethodName :initform nil)
   (f_subTotal :initform nil)
   (f_shippingCost :initform nil)
   (f_tax :initform nil)
   (f_total :initform nil)
   (f_special :initform nil)
   (f_userComment :initform nil)
   (f_userCancelComment :initform nil)
   (f_storeComment :initform nil)
   (f_storeCancelComment :initform nil)))

    
(defun UpdateOrderHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'UpdateOrderHelper)))
    (UpdateOrderHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun UpdateOrderHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "TagHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 l_pageContext))
        (jm_getFormData_0 this)))
  this)

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this UpdateOrderHelper))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_entryId) (jm_getParameter_1 (JR.lexicalField this 'f_request) (slot-value (EntryData.jm_getInstance_0) 'f_ID)))
        (setf (JR.lexicalField this 'f_orderId) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderData.jstatic_ID)))
        (setf (JR.lexicalField this 'f_userName) (jm_getParameter_1 (JR.lexicalField this 'f_request) (UserData.jstatic_USERNAME)))
        (setf (JR.lexicalField this 'f_storeName) (jm_getParameter_1 (JR.lexicalField this 'f_request) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)))
        (setf (JR.lexicalField this 'f_shipDate) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_SHIPPEDDATE)))
        (setf (JR.lexicalField this 'f_orderDate) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_ORDERDATE)))
        (setf (JR.lexicalField this 'f_transDate) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_TRANSDATE)))
        (setf (JR.lexicalField this 'f_cancelDate) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_CANCELDATE)))
        (setf (JR.lexicalField this 'f_status) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_STATUS)))
        (setf (JR.lexicalField this 'f_paymentMethod) (jm_getParameter_1 (JR.lexicalField this 'f_request) (PaymentData.jstatic_METHOD)))
        (setf (JR.lexicalField this 'f_name) (jm_getParameter_1 (JR.lexicalField this 'f_request) (PaymentData.jstatic_NAME)))
        (setf (JR.lexicalField this 'f_type) (jm_getParameter_1 (JR.lexicalField this 'f_request) (PaymentData.jstatic_TYPE)))
        (setf (JR.lexicalField this 'f_expiration) (jm_getParameter_1 (JR.lexicalField this 'f_request) (PaymentData.jstatic_EXPIRATION)))
        (setf (JR.lexicalField this 'f_number) (jm_getParameter_1 (JR.lexicalField this 'f_request) (PaymentData.jstatic_NUMBER)))
        (setf (JR.lexicalField this 'f_encryption) (jm_getParameter_1 (JR.lexicalField this 'f_request) (slot-value (EntryData.jm_getInstance_0) 'f_ENCRYPTION)))
        (setf (JR.lexicalField this 'f_billingName) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BillingAddressData.jstatic_NAME)))
        (setf (JR.lexicalField this 'f_billingStreet) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BillingAddressData.jstatic_STREET)))
        (setf (JR.lexicalField this 'f_billingCity) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BillingAddressData.jstatic_CITY)))
        (setf (JR.lexicalField this 'f_billingState) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BillingAddressData.jstatic_STATE)))
        (setf (JR.lexicalField this 'f_billingCode) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BillingAddressData.jstatic_CODE)))
        (setf (JR.lexicalField this 'f_billingCountry) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BillingAddressData.jstatic_COUNTRY)))
        (setf (JR.lexicalField this 'f_shippingName) (jm_getParameter_1 (JR.lexicalField this 'f_request) (ShippingAddressData.jstatic_NAME)))
        (setf (JR.lexicalField this 'f_shippingStreet) (jm_getParameter_1 (JR.lexicalField this 'f_request) (ShippingAddressData.jstatic_STREET)))
        (setf (JR.lexicalField this 'f_shippingCity) (jm_getParameter_1 (JR.lexicalField this 'f_request) (ShippingAddressData.jstatic_CITY)))
        (setf (JR.lexicalField this 'f_shippingState) (jm_getParameter_1 (JR.lexicalField this 'f_request) (ShippingAddressData.jstatic_STATE)))
        (setf (JR.lexicalField this 'f_shippingCode) (jm_getParameter_1 (JR.lexicalField this 'f_request) (ShippingAddressData.jstatic_CODE)))
        (setf (JR.lexicalField this 'f_shippingCountry) (jm_getParameter_1 (JR.lexicalField this 'f_request) (ShippingAddressData.jstatic_COUNTRY)))
        (setf (JR.lexicalField this 'f_shippingMethodName) (jm_getParameter_1 (JR.lexicalField this 'f_request) (ShippingMethodData.jstatic_NAME)))
        (setf (JR.lexicalField this 'f_subTotal) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_SUBTOTAL)))
        (setf (JR.lexicalField this 'f_shippingCost) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_SHIPPINGCOST)))
        (setf (JR.lexicalField this 'f_tax) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_TAX)))
        (setf (JR.lexicalField this 'f_total) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_TOTAL)))
        (setf (JR.lexicalField this 'f_special) (jm_getParameter_1 (JR.lexicalField this 'f_request) (slot-value (EntryData.jm_getInstance_0) 'f_SPECIAL)))
        (setf (JR.lexicalField this 'f_userComment) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderData.jstatic_CUSTOMERCOMMENT)))
        (setf (JR.lexicalField this 'f_userCancelComment) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderData.jstatic_CUSTOMERCANCELCOMMENT)))
        (setf (JR.lexicalField this 'f_storeComment) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderData.jstatic_STORECOMMENT)))
        (setf (JR.lexicalField this 'f_storeCancelComment) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderData.jstatic_STORECANCELCOMMENT))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this UpdateOrderHelper))
  (let (l_success l_orderHashMap l_whereHashMap l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Successful update")
            (setf l_orderHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (setf l_whereHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_orderHashMap (slot-value (EntryData.jm_getInstance_0) 'f_ID) (JR.lexicalField this 'f_entryId))
            (jm_put_2 l_orderHashMap (OrderData.jstatic_ID) (JR.lexicalField this 'f_orderId))
            (jm_put_2 l_orderHashMap (UserData.jstatic_USERNAME) (JR.lexicalField this 'f_userName))
            (jm_put_2 l_orderHashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) (JR.lexicalField this 'f_storeName))
            (jm_put_2 l_orderHashMap (OrderHistoryData.jstatic_SHIPPEDDATE) (JR.lexicalField this 'f_shipDate))
            (jm_put_2 l_orderHashMap (OrderHistoryData.jstatic_ORDERDATE) (JR.lexicalField this 'f_orderDate))
            (jm_put_2 l_orderHashMap (OrderHistoryData.jstatic_TRANSDATE) (JR.lexicalField this 'f_transDate))
            (jm_put_2 l_orderHashMap (OrderHistoryData.jstatic_CANCELDATE) (JR.lexicalField this 'f_cancelDate))
            (jm_put_2 l_orderHashMap (OrderHistoryData.jstatic_STATUS) (JR.lexicalField this 'f_status))
            (jm_put_2 l_orderHashMap (PaymentData.jstatic_METHOD) (JR.lexicalField this 'f_paymentMethod))
            (jm_put_2 l_orderHashMap (PaymentData.jstatic_NAME) (JR.lexicalField this 'f_name))
            (jm_put_2 l_orderHashMap (PaymentData.jstatic_TYPE) (JR.lexicalField this 'f_type))
            (jm_put_2 l_orderHashMap (PaymentData.jstatic_EXPIRATION) (JR.lexicalField this 'f_expiration))
            (jm_put_2 l_orderHashMap (BillingAddressData.jstatic_NAME) (JR.lexicalField this 'f_billingName))
            (jm_put_2 l_orderHashMap (BillingAddressData.jstatic_STREET) (JR.lexicalField this 'f_billingStreet))
            (jm_put_2 l_orderHashMap (BillingAddressData.jstatic_CITY) (JR.lexicalField this 'f_billingCity))
            (jm_put_2 l_orderHashMap (BillingAddressData.jstatic_STATE) (JR.lexicalField this 'f_billingState))
            (jm_put_2 l_orderHashMap (BillingAddressData.jstatic_CODE) (JR.lexicalField this 'f_billingCode))
            (jm_put_2 l_orderHashMap (BillingAddressData.jstatic_COUNTRY) (JR.lexicalField this 'f_billingCountry))
            (jm_put_2 l_orderHashMap (ShippingAddressData.jstatic_NAME) (JR.lexicalField this 'f_shippingName))
            (jm_put_2 l_orderHashMap (ShippingAddressData.jstatic_STREET) (JR.lexicalField this 'f_shippingStreet))
            (jm_put_2 l_orderHashMap (ShippingAddressData.jstatic_CITY) (JR.lexicalField this 'f_shippingCity))
            (jm_put_2 l_orderHashMap (ShippingAddressData.jstatic_STATE) (JR.lexicalField this 'f_shippingState))
            (jm_put_2 l_orderHashMap (ShippingAddressData.jstatic_CODE) (JR.lexicalField this 'f_shippingCode))
            (jm_put_2 l_orderHashMap (ShippingAddressData.jstatic_COUNTRY) (JR.lexicalField this 'f_shippingCountry))
            (jm_put_2 l_orderHashMap (ShippingMethodData.jstatic_NAME) (JR.lexicalField this 'f_shippingMethodName))
            (jm_put_2 l_orderHashMap (OrderHistoryData.jstatic_SUBTOTAL) (JR.lexicalField this 'f_subTotal))
            (jm_put_2 l_orderHashMap (OrderHistoryData.jstatic_SHIPPINGCOST) (JR.lexicalField this 'f_shippingCost))
            (jm_put_2 l_orderHashMap (OrderHistoryData.jstatic_TAX) (JR.lexicalField this 'f_tax))
            (jm_put_2 l_orderHashMap (OrderHistoryData.jstatic_TOTAL) (JR.lexicalField this 'f_total))
            (jm_put_2 l_orderHashMap (slot-value (EntryData.jm_getInstance_0) 'f_SPECIAL) (JR.lexicalField this 'f_special))
            (jm_put_2 l_orderHashMap (OrderData.jstatic_CUSTOMERCOMMENT) (JR.lexicalField this 'f_userComment))
            (jm_put_2 l_orderHashMap (OrderData.jstatic_CUSTOMERCANCELCOMMENT) (JR.lexicalField this 'f_userCancelComment))
            (jm_put_2 l_orderHashMap (OrderData.jstatic_STORECOMMENT) (JR.lexicalField this 'f_storeComment))
            (jm_put_2 l_orderHashMap (OrderData.jstatic_STORECANCELCOMMENT) (JR.lexicalField this 'f_storeCancelComment))
            (jm_put_2 l_whereHashMap (OrderData.jstatic_ID) (JR.lexicalField this 'f_orderId))
            (jm_update_2 (OrderHistoryEntityFactory.jm_getInstance_0) l_whereHashMap l_orderHashMap)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "update()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to update order table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "update()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "UpdateOrderHelper" "TagHelper")


(JR.classPackage "UpdateOrderHelper" "admin.taghelpers")

