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
;;;; package org.allbinary.data.tables.user.commerce.inventory.order

(defclass OrderHistoryEntity (AbSqlBean)
  ((f_logUtil :initform nil)
   (f_tableName :initform nil)))

(JR.registerInterfaces (quote OrderHistoryEntity) (quote (OrderHistoryEntityInterface )))

    
(defun OrderHistoryEntity.jnew_0 ()
  (let ((this (make-instance 'OrderHistoryEntity)))
    (OrderHistoryEntity.jinit_0 this)
    this))

(defun OrderHistoryEntity.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBean" 1 this (HistoryDbInitInfo.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_tableName) "orderhistory") nil)
        (jm_setTableName_1 this (JR.lexicalField this 'f_tableName))))
  this)

    
(unless (fboundp 'jm_insert_2) (cl-defgeneric jm_insert_2 (this p1 p2)))
(cl-defmethod jm_insert_2 ((this OrderHistoryEntity) l_userName l_order)
  (let (l_vector l_paymentInterface l_billingAddress l_shippingAddress l_abeClientInformation l_storeFrontInterface l_shippingInterface l_shippingCost l_basketInterface l_subTotal l_taxRate l_tax l_total l_empty l_ZERO l_calendar l_time l_random)
    (cl-block jreturn
        (setf l_vector (BasicArrayListD.jnew_0))
        (condition-case jcaught (progn
            (setf l_paymentInterface (jm_getDefault_1 (PaymentEntity.jnew_0) l_userName))
            (setf l_billingAddress (jm_getDefault_0 (BillingAddressesEntity.jnew_1 l_userName)))
            (setf l_shippingAddress (jm_getDefault_0 (ShippingAddressesEntity.jnew_1 l_userName)))
            (setf l_abeClientInformation (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
            (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (jm_getStoreName_0 l_order)))
            (setf l_shippingInterface (jm_getShippingInterface_1 (ShippingMethods.jnew_2 l_abeClientInformation l_storeFrontInterface) (jm_getShippingMethod_0 l_order)))
            (setf l_shippingCost (jm_getCost_1 l_shippingInterface l_order))
            (setf l_basketInterface (jm_getBasket_0 l_order))
            (setf l_subTotal (jm_getSubTotal_0 l_basketInterface))
            (setf l_taxRate (jm_getTaxRate_2 (jm_getInstance_2 (TaxFactory.jm_getInstance_0) l_abeClientInformation l_storeFrontInterface) l_shippingAddress l_storeFrontInterface))
            (setf l_tax (Money.jnew_0))
            (setf l_total (Money.jnew_0))
            (jm_add_1 l_total (jm_toString_0 l_shippingCost))
            (jm_add_1 l_total (jm_toString_0 l_subTotal))
            (jm_add_1 l_tax (jm_toString_0 l_total))
            (jm_multiply_1 l_tax l_taxRate)
            (jm_add_1 l_total (jm_toString_0 l_tax))
            (setf l_empty (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (jm_add_1 l_vector (jm_getNext_0 (OrderHistoryIdGenerator.jnew_0)))
            (setf l_ZERO (slot-value (TableDataFactory.jm_getInstance_0) 'f_ZERO_STRING))
            (jm_add_1 l_vector (jm_getId_0 l_order))
            (jm_add_1 l_vector l_userName)
            (jm_add_1 l_vector (jm_getStoreName_0 l_order))
            (setf l_calendar (Calendar.jm_getInstance_0))
            (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
            (jm_add_1 l_vector l_ZERO)
            (jm_add_1 l_vector l_time)
            (jm_add_1 l_vector l_ZERO)
            (jm_add_1 l_vector l_ZERO)
            (jm_add_1 l_vector (OrderHistoryData.jstatic_PREPROCESSING))
            (jm_add_1 l_vector (jm_getPaymentMethod_0 l_order))
            (if (not (null l_paymentInterface))
                (progn
                (jm_add_1 l_vector (jm_getName_0 l_paymentInterface))
                (jm_add_1 l_vector (jm_getType_0 l_paymentInterface))
                (jm_add_1 l_vector (jm_getExpiration_0 l_paymentInterface))
                (setf l_random (jm_nextInt_1 (Random.jnew_0) (SuperCrypt.jstatic_KEYMAX)))
                (jm_add_1 l_vector (jm_encrypt_1 (SuperCrypt.jnew_1 l_random) (jm_getNumber_0 l_paymentInterface)))
                (jm_add_1 l_vector (jm_toString_0 l_random)))
                (progn
                (jm_add_1 l_vector l_empty)
                (jm_add_1 l_vector l_empty)
                (jm_add_1 l_vector l_empty)
                (jm_add_1 l_vector l_empty)
                (jm_add_1 l_vector l_ZERO)))
            (if (not (null l_billingAddress))
                (progn
                (jm_add_1 l_vector (jm_getName_0 l_billingAddress))
                (jm_add_1 l_vector (jm_getStreet_0 l_billingAddress))
                (jm_add_1 l_vector (jm_getCity_0 l_billingAddress))
                (jm_add_1 l_vector (jm_getState_0 l_billingAddress))
                (jm_add_1 l_vector (jm_getCode_0 l_billingAddress))
                (jm_add_1 l_vector (jm_getCountry_0 l_billingAddress)))
                (progn
                (jm_add_1 l_vector l_empty)
                (jm_add_1 l_vector l_empty)
                (jm_add_1 l_vector l_empty)
                (jm_add_1 l_vector l_empty)
                (jm_add_1 l_vector l_empty)
                (jm_add_1 l_vector l_empty)))
            (if (not (null l_shippingAddress))
                (progn
                (jm_add_1 l_vector (jm_getName_0 l_shippingAddress))
                (jm_add_1 l_vector (jm_getStreet_0 l_shippingAddress))
                (jm_add_1 l_vector (jm_getCity_0 l_shippingAddress))
                (jm_add_1 l_vector (jm_getState_0 l_shippingAddress))
                (jm_add_1 l_vector (jm_getCode_0 l_shippingAddress))
                (jm_add_1 l_vector (jm_getCountry_0 l_shippingAddress)))
                (progn
                (jm_add_1 l_vector l_empty)
                (jm_add_1 l_vector l_empty)
                (jm_add_1 l_vector l_empty)
                (jm_add_1 l_vector l_empty)
                (jm_add_1 l_vector l_empty)
                (jm_add_1 l_vector l_empty)))
            (jm_add_1 l_vector (jm_getShippingMethod_0 l_order))
            (jm_add_1 l_vector (jm_toString_0 l_subTotal))
            (jm_add_1 l_vector (jm_toString_0 l_shippingCost))
            (jm_add_1 l_vector (jm_toString_0 l_tax))
            (jm_add_1 l_vector (jm_toString_0 l_total))
            (jm_add_1 l_vector (jm_getSpecial_0 l_order))
            (jm_add_1 l_vector (jm_getUserComments_0 l_order))
            (jm_add_1 l_vector (jm_getUserCancelComments_0 l_order))
            (jm_add_1 l_vector (jm_getStoreComments_0 l_order))
            (jm_add_1 l_vector (jm_getStoreCancelComments_0 l_order))
            (jm_insert_1 this l_vector)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this (JR.lexicalField this 'f_INSERT))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat "Command Failed: " (JR.str l_vector)) this (JR.lexicalField this 'f_INSERT) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this OrderHistoryEntity) l_values)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.superCall (quote AbSqlBean) (function jm_insert_1) this l_values)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this (JR.lexicalField this 'f_INSERT))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (JR.lexicalField this 'f_INSERT) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setStatus_2) (cl-defgeneric jm_setStatus_2 (this p1 p2)))
(cl-defmethod jm_setStatus_2 ((this OrderHistoryEntity) l_orderId l_status)
  (let (l_calendar l_time l_updateHashMap)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_calendar (Calendar.jm_getInstance_0))
            (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
            (setf l_updateHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_updateHashMap (OrderHistoryData.jstatic_STATUS) l_status)
            (if (= (JR.compareTo l_status (OrderHistoryData.jstatic_CANCELLED)) 0)
                (progn
                (jm_put_2 l_updateHashMap (OrderHistoryData.jstatic_CANCELDATE) l_time))
                (if (= (JR.compareTo l_status (OrderHistoryData.jstatic_SHIPPED)) 0)
                (progn
                (jm_put_2 l_updateHashMap (OrderHistoryData.jstatic_SHIPPEDDATE) l_time))))
            (JR.superCall (quote AbSqlBean) (function jm_updateWhere_3) this (OrderData.jstatic_ID) l_orderId l_updateHashMap)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "setStatus" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setPaymentMethod_2) (cl-defgeneric jm_setPaymentMethod_2 (this p1 p2)))
(cl-defmethod jm_setPaymentMethod_2 ((this OrderHistoryEntity) l_orderId l_paymentMethod)
  (let (l_calendar l_time l_updateHashMap)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_calendar (Calendar.jm_getInstance_0))
            (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
            (setf l_updateHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_updateHashMap (PaymentData.jstatic_METHOD) l_paymentMethod)
            (jm_put_2 l_updateHashMap (OrderHistoryData.jstatic_TRANSDATE) l_time)
            (JR.superCall (quote AbSqlBean) (function jm_updateWhere_3) this (OrderData.jstatic_ID) l_orderId l_updateHashMap)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "setPaymentMethod" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getStoreOrders_1) (cl-defgeneric jm_getStoreOrders_1 (this p1)))
(cl-defmethod jm_getStoreOrders_1 ((this OrderHistoryEntity) l_storeFrontInterface)
  (let (l_orderReviewVector l_whereHashMap l_orderHashMapVector l_size l_orderReviewHashMap l_orderReview l_i)
    (cl-block jreturn
        (setf l_orderReviewVector (BasicArrayListD.jnew_0))
        (setf l_whereHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_whereHashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) (jm_getName_0 l_storeFrontInterface))
        (setf l_orderHashMapVector (JR.superCall (quote AbSqlBean) (function jm_getRows_1) this l_whereHashMap))
        (setf l_size (jm_size_0 l_orderHashMapVector))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_orderReviewHashMap (jm_get_1 l_orderHashMapVector l_i))
            (setf l_orderReview (OrderHistory.jnew_2 (Basket.jnew_0) l_orderReviewHashMap))
            (jm_add_1 l_orderReviewVector l_orderReview))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_orderReviewVector))))

    
(unless (fboundp 'jm_getOrders_1) (cl-defgeneric jm_getOrders_1 (this p1)))
(cl-defmethod jm_getOrders_1 ((this OrderHistoryEntity) l_userName)
  (let (l_orderReviewVector l_whereHashMap l_orderHashMapVector l_size l_orderReviewHashMap l_orderReview l_index)
    (cl-block jreturn
        (setf l_orderReviewVector (BasicArrayListD.jnew_0))
        (setf l_whereHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_whereHashMap (UserData.jstatic_USERNAME) l_userName)
        (setf l_orderHashMapVector (JR.superCall (quote AbSqlBean) (function jm_getRows_1) this l_whereHashMap))
        (setf l_size (jm_size_0 l_orderHashMapVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_orderReviewHashMap (jm_get_1 l_orderHashMapVector l_index))
            (setf l_orderReview (OrderHistory.jnew_2 (Basket.jnew_0) l_orderReviewHashMap))
            (jm_add_1 l_orderReviewVector l_orderReview))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_orderReviewVector))))

    
(unless (fboundp 'jm_getOrders_3) (cl-defgeneric jm_getOrders_3 (this p1 p2 p3)))
(cl-defmethod jm_getOrders_3 ((this OrderHistoryEntity) l_status l_fromDate l_toDate)
  (let (l_orderReviewVector l_whereHashMap l_orderHashMapVector l_size l_orderReviewHashMap l_orderReview l_index)
    (cl-block jreturn
        (setf l_orderReviewVector (BasicArrayListD.jnew_0))
        (setf l_whereHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_whereHashMap (OrderHistoryData.jstatic_STATUS) l_status)
        (setf l_orderHashMapVector (JR.superCall (quote AbSqlBean) (function jm_getRowsWhereBetween_4) this l_whereHashMap (OrderHistoryData.jstatic_ORDERDATE) l_fromDate l_toDate))
        (setf l_size (jm_size_0 l_orderHashMapVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_orderReviewHashMap (jm_get_1 l_orderHashMapVector l_index))
            (setf l_orderReview (OrderHistory.jnew_2 (Basket.jnew_0) l_orderReviewHashMap))
            (jm_add_1 l_orderReviewVector l_orderReview))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_orderReviewVector))))

    
(unless (fboundp 'jm_getOrders_2) (cl-defgeneric jm_getOrders_2 (this p1 p2)))
(cl-defmethod jm_getOrders_2 ((this OrderHistoryEntity) l_fromDate l_toDate)
  (let (l_orderReviewVector l_orderHashMapVector l_size l_orderReviewHashMap l_orderReview l_index)
    (cl-block jreturn
        (setf l_orderReviewVector (BasicArrayListD.jnew_0))
        (setf l_orderHashMapVector (JR.superCall (quote AbSqlBean) (function jm_getRowsWhereBetween_3) this (OrderHistoryData.jstatic_ORDERDATE) l_fromDate l_toDate))
        (setf l_size (jm_size_0 l_orderHashMapVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_orderReviewHashMap (jm_get_1 l_orderHashMapVector l_index))
            (setf l_orderReview (OrderHistory.jnew_2 (Basket.jnew_0) l_orderReviewHashMap))
            (jm_add_1 l_orderReviewVector l_orderReview))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_orderReviewVector))))

    
(unless (fboundp 'jm_getOrder_1) (cl-defgeneric jm_getOrder_1 (this p1)))
(cl-defmethod jm_getOrder_1 ((this OrderHistoryEntity) l_id)
  (let (l_whereHashMap l_orderReviewHashMap l_orderHistory)
    (cl-block jreturn
        (setf l_whereHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_whereHashMap (OrderData.jstatic_ID) l_id)
        (setf l_orderReviewHashMap (JR.superCall (quote AbSqlBean) (function jm_getRow_1) this l_whereHashMap))
        (if (not (null l_orderReviewHashMap))
            (progn
            (setf l_orderHistory (OrderHistory.jnew_2 (Basket.jnew_0) l_orderReviewHashMap))
            (cl-return-from jreturn l_orderHistory))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_createTableStatement_0) (cl-defgeneric jm_createTableStatement_0 (this)))
(cl-defmethod jm_createTableStatement_0 ((this OrderHistoryEntity))
  (let (l_entryData l_stringBuffer)
    (cl-block jreturn
        (setf l_entryData (EntryData.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "CREATE TABLE ")
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_tableName))
        (jm_append_1 l_stringBuffer " (")
        (jm_append_1 l_stringBuffer (slot-value l_entryData 'f_ID))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (OrderData.jstatic_ID))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (UserData.jstatic_USERNAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (OrderHistoryData.jstatic_SHIPPEDDATE))
        (jm_append_1 l_stringBuffer " BIGINT(19) UNSIGNED ,")
        (jm_append_1 l_stringBuffer (OrderHistoryData.jstatic_ORDERDATE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (OrderHistoryData.jstatic_TRANSDATE))
        (jm_append_1 l_stringBuffer " BIGINT(19) UNSIGNED ,")
        (jm_append_1 l_stringBuffer (OrderHistoryData.jstatic_CANCELDATE))
        (jm_append_1 l_stringBuffer " BIGINT(19) UNSIGNED ,")
        (jm_append_1 l_stringBuffer (OrderHistoryData.jstatic_STATUS))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (PaymentData.jstatic_METHOD))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (PaymentData.jstatic_NAME))
        (jm_append_1 l_stringBuffer " VARCHAR(255) ,")
        (jm_append_1 l_stringBuffer (PaymentData.jstatic_TYPE))
        (jm_append_1 l_stringBuffer " VARCHAR(255) ,")
        (jm_append_1 l_stringBuffer (PaymentData.jstatic_EXPIRATION))
        (jm_append_1 l_stringBuffer " VARCHAR(255) ,")
        (jm_append_1 l_stringBuffer (PaymentData.jstatic_NUMBER))
        (jm_append_1 l_stringBuffer " VARCHAR(255) ,")
        (jm_append_1 l_stringBuffer (slot-value l_entryData 'f_ENCRYPTION))
        (jm_append_1 l_stringBuffer " BIGINT(19) UNSIGNED ,")
        (jm_append_1 l_stringBuffer (BillingAddressData.jstatic_NAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (BillingAddressData.jstatic_STREET))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (BillingAddressData.jstatic_CITY))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (BillingAddressData.jstatic_STATE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (BillingAddressData.jstatic_CODE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (BillingAddressData.jstatic_COUNTRY))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (ShippingAddressData.jstatic_NAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (ShippingAddressData.jstatic_STREET))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (ShippingAddressData.jstatic_CITY))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (ShippingAddressData.jstatic_STATE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (ShippingAddressData.jstatic_CODE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (ShippingAddressData.jstatic_COUNTRY))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (ShippingMethodData.jstatic_NAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (OrderHistoryData.jstatic_SUBTOTAL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (OrderHistoryData.jstatic_SHIPPINGCOST))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (OrderHistoryData.jstatic_TAX))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (OrderHistoryData.jstatic_TOTAL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_entryData 'f_SPECIAL))
        (jm_append_1 l_stringBuffer " VARCHAR(255) ,")
        (jm_append_1 l_stringBuffer (OrderData.jstatic_CUSTOMERCOMMENT))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL))
        (jm_append_1 l_stringBuffer (OrderData.jstatic_CUSTOMERCANCELCOMMENT))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL))
        (jm_append_1 l_stringBuffer (OrderData.jstatic_STORECOMMENT))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL))
        (jm_append_1 l_stringBuffer (OrderData.jstatic_STORECANCELCOMMENT))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL))
        (jm_append_1 l_stringBuffer "PRIMARY KEY(")
        (jm_append_1 l_stringBuffer (slot-value l_entryData 'f_ID))
        (jm_append_1 l_stringBuffer ") )")
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_createTable_0) (cl-defgeneric jm_createTable_0 (this)))
(cl-defmethod jm_createTable_0 ((this OrderHistoryEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_createTable_1) this (jm_createTableStatement_0 this))))))

    
(unless (fboundp 'jm_dropTable_0) (cl-defgeneric jm_dropTable_0 (this)))
(cl-defmethod jm_dropTable_0 ((this OrderHistoryEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_dropTable_0) this)))))

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this OrderHistoryEntity) l_whereHashMap l_orderHashMap)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_updateWhere_2 this l_whereHashMap l_orderHashMap)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "OrderHistoryEntity" "AbSqlBean")
(JR.inheritStatics "OrderHistoryEntity" "OrderHistoryEntityInterface")


(JR.classPackage "OrderHistoryEntity" "org.allbinary.data.tables.user.commerce.inventory.order")

