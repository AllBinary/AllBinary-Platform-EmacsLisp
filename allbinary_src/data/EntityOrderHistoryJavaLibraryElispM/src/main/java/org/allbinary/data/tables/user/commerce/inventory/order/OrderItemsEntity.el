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

(defclass OrderItemsEntity (AbSqlBean)
  ((f_logUtil :initform nil)
   (f_basicItemData :initform nil)
   (f_tableName :initform nil)))

(JR.registerInterfaces (quote OrderItemsEntity) (quote (OrderItemsEntityInterface )))

    
(defun OrderItemsEntity.jnew_0 ()
  (let ((this (make-instance 'OrderItemsEntity)))
    (OrderItemsEntity.jinit_0 this)
    this))

(defun OrderItemsEntity.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBean" 1 this (HistoryDbInitInfo.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
    (setf (slot-value this 'f_tableName) "orderitems") nil)
        (jm_setTableName_1 this (JR.lexicalField this 'f_tableName))))
  this)

    
(unless (fboundp 'jm_insert_2) (cl-defgeneric jm_insert_2 (this p1 p2)))
(cl-defmethod jm_insert_2 ((this OrderItemsEntity) l_userName l_order)
  (let (l_vector l_basket l_items l_ZERO_STRING l_EMPTY_STRING l_inventoryEntity l_itemsArray l_itemsSize l_item l_itemInterface l_i)
    (cl-block jreturn
        (setf l_vector (BasicArrayListD.jnew_0))
        (condition-case jcaught (progn
            (setf l_basket (jm_getBasket_0 l_order))
            (setf l_items (jm_getIds_0 l_basket))
            (setf l_ZERO_STRING (slot-value (TableDataFactory.jm_getInstance_0) 'f_ZERO_STRING))
            (setf l_EMPTY_STRING (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (setf l_inventoryEntity (jm_getInventoryEntityInstance_0 (InventoryEntityFactory.jm_getInstance_0)))
            (setf l_itemsArray (jm_toArray_0 l_items))
            (setf l_itemsSize (length l_itemsArray))
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i l_itemsSize)
                    (cl-block jcontinue
                (setf l_item (aref l_itemsArray l_i))
                (setf l_itemInterface (jm_getItem_1 l_inventoryEntity l_item))
                (setf l_vector (BasicArrayListD.jnew_0))
                (jm_add_1 l_vector (jm_getNext_0 (OrderItemIdGenerator.jnew_0)))
                (jm_add_1 l_vector (jm_getId_0 l_order))
                (jm_add_1 l_vector (slot-value (TableDataFactory.jm_getInstance_0) 'f_INTEGER_MAX_VALUE_STRING))
                (jm_add_1 l_vector l_userName)
                (jm_add_1 l_vector (jm_getStoreName_0 l_order))
                (jm_add_1 l_vector (jm_getId_0 l_itemInterface))
                (jm_add_1 l_vector (JR.toString (jm_getNumberOf_1 l_basket l_item)))
                (jm_add_1 l_vector (jm_getNewOrUsed_0 l_itemInterface))
                (jm_add_1 l_vector (jm_getSummary_0 l_itemInterface))
                (jm_add_1 l_vector (jm_getDistributor_0 l_itemInterface))
                (jm_add_1 l_vector (jm_getIdUsedByDistributor_0 l_itemInterface))
                (jm_add_1 l_vector (jm_getProducedBy_0 l_itemInterface))
                (jm_add_1 l_vector (jm_getProductionDate_0 l_itemInterface))
                (jm_add_1 l_vector (jm_getStartProductionDate_0 l_itemInterface))
                (jm_add_1 l_vector (jm_getDescription_0 l_itemInterface))
                (jm_add_1 l_vector (jm_getKeywords_0 l_itemInterface))
                (jm_add_1 l_vector (jm_getCategory_0 l_itemInterface))
                (jm_add_1 l_vector (jm_getType_0 l_itemInterface))
                (jm_add_1 l_vector (jm_getSmallImage_0 l_itemInterface))
                (jm_add_1 l_vector (jm_getMediumImage_0 l_itemInterface))
                (jm_add_1 l_vector (jm_getLargeImage_0 l_itemInterface))
                (jm_add_1 l_vector (jm_getWeight_0 l_itemInterface))
                (jm_add_1 l_vector (JR.toString (jm_getPrice_0 l_itemInterface)))
                (jm_add_1 l_vector (jm_getComment_0 l_itemInterface))
                (jm_add_1 l_vector (jm_getCustoms_0 l_itemInterface))
                (jm_add_1 l_vector (jm_getDownloads_0 l_itemInterface))
                (jm_add_1 l_vector l_EMPTY_STRING)
                (jm_add_1 l_vector l_EMPTY_STRING)
                (jm_add_1 l_vector l_EMPTY_STRING)
                (jm_add_1 l_vector l_EMPTY_STRING)
                (jm_add_1 l_vector l_EMPTY_STRING)
                (jm_add_1 l_vector l_EMPTY_STRING)
                (jm_add_1 l_vector l_EMPTY_STRING)
                (jm_add_1 l_vector l_EMPTY_STRING)
                (jm_add_1 l_vector l_EMPTY_STRING)
                (jm_add_1 l_vector l_EMPTY_STRING)
                (jm_add_1 l_vector l_EMPTY_STRING)
                (jm_add_1 l_vector l_EMPTY_STRING)
                (jm_add_1 l_vector l_EMPTY_STRING)
                (jm_add_1 l_vector l_ZERO_STRING)
                (jm_add_1 l_vector l_ZERO_STRING)
                (jm_add_1 l_vector l_ZERO_STRING)
                (jm_add_1 l_vector l_ZERO_STRING)
                (jm_insert_1 this l_vector))
                    (setf l_i (JR.i32 (+ l_i 1))))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Command Success Added: " (JR.str (jm_size_0 l_items))) this (JR.lexicalField this 'f_INSERT))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat "Command Failed: " (jm_toString_0 l_vector)) this (JR.lexicalField this 'f_INSERT) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setStatus_3) (cl-defgeneric jm_setStatus_3 (this p1 p2 p3)))
(cl-defmethod jm_setStatus_3 ((this OrderItemsEntity) l_orderId l_groupId l_status)
  (let (l_whereHashMap l_updateHashMap)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_whereHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (setf l_updateHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_whereHashMap (OrderData.jstatic_ID) l_orderId)
            (jm_put_2 l_whereHashMap (ShippingMethodData.jstatic_GROUP) l_groupId)
            (jm_put_2 l_updateHashMap (OrderHistoryData.jstatic_STATUS) l_status)
            (JR.superCall (quote AbSqlBean) (function jm_updateWhere_2) this l_whereHashMap l_updateHashMap)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "setStatus" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isEverythingShipped_1) (cl-defgeneric jm_isEverythingShipped_1 (this p1)))
(cl-defmethod jm_isEverythingShipped_1 ((this OrderItemsEntity) l_orderId)
  (let (l_itemStatusVector l_size l_status l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_itemStatusVector (JR.superCall (quote AbSqlBean) (function jm_getColumnWhere_3) this (OrderHistoryData.jstatic_STATUS) (OrderData.jstatic_ID) l_orderId))
            (setf l_size (jm_size_0 l_itemStatusVector))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_status (jm_get_1 l_itemStatusVector l_index))
                (if (/= (JR.compareTo l_status (OrderHistoryData.jstatic_SHIPPED)) 0)
                    (progn
                    (cl-return-from jreturn nil))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "isEverythingShipped" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getBasketReview_1) (cl-defgeneric jm_getBasketReview_1 (this p1)))
(cl-defmethod jm_getBasketReview_1 ((this OrderItemsEntity) l_orderId)
  (let (l_basketReview l_keyValues l_items l_entryData l_EMPTY_STRING l_itemsArray l_itemsSize l_itemHashMap l_item l_i)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_basketReview (BasketReview.jnew_0))
            (setf l_keyValues (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_keyValues (OrderData.jstatic_ID) l_orderId)
            (setf l_items (JR.superCall (quote AbSqlBean) (function jm_getRows_1) this l_keyValues))
            (setf l_entryData (EntryData.jm_getInstance_0))
            (if (and (not (null l_items)) (> (jm_size_0 l_items) 0))
                (progn
                (setf l_EMPTY_STRING (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
                (setf l_itemsArray (jm_toArray_0 l_items))
                (setf l_itemsSize (length l_itemsArray))
                (progn
                    (setf l_i 0)
                    (cl-block jbreak (while (< l_i l_itemsSize)
                        (cl-block jcontinue
                    (setf l_itemHashMap (aref l_itemsArray l_i))
                    (jm_put_2 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_INBASKETS) l_EMPTY_STRING)
                    (jm_put_2 l_itemHashMap (slot-value l_entryData 'f_ENABLE) l_EMPTY_STRING)
                    (jm_put_2 l_itemHashMap (slot-value l_entryData 'f_TIMECREATED) l_EMPTY_STRING)
                    (jm_put_2 l_itemHashMap (slot-value l_entryData 'f_LASTMODIFIED) l_EMPTY_STRING)
                    (jm_put_2 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_GROUPS) l_EMPTY_STRING)
                    (jm_put_2 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_OPTIONS) l_EMPTY_STRING)
                    (jm_put_2 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_PERMISSIONS) l_EMPTY_STRING)
                    (jm_put_2 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_SPECIALS) l_EMPTY_STRING)
                    (setf l_item (Item.jnew_1 l_itemHashMap))
                    (jm_addItem_1 l_basketReview l_item))
                        (setf l_i (JR.i32 (+ l_i 1))))))
                (cl-return-from jreturn l_basketReview))
                (progn
                (cl-return-from jreturn nil)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "getBasketReview" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_createTableStatement_0) (cl-defgeneric jm_createTableStatement_0 (this)))
(cl-defmethod jm_createTableStatement_0 ((this OrderItemsEntity))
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
        (jm_append_1 l_stringBuffer (ShippingMethodData.jstatic_GROUP))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (UserData.jstatic_USERNAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_NUMBER))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_NEWORUSED))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_SUMMARY))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_DISTRIBUTOR))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_IDUSEDBYDISTRIBUTOR))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_PRODUCEDBY))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_PRODUCTIONDATE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_STARTPRODUCTIONDATE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_DESCRIPTION))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_KEYWORDS))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_CATEGORY))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_TYPE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_SMALLIMAGE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_MEDIUMIMAGE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_LARGEIMAGE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_WEIGHT))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_PRICE))
        (jm_append_1 l_stringBuffer " VARCHAR(20) NOT NULL,")
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_COMMENT))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_CUSTOMS))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_DOWNLOADS))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (ShippingMethodData.jstatic_COST))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (OrderHistoryData.jstatic_TAX))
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
        (jm_append_1 l_stringBuffer (slot-value l_entryData 'f_SPECIAL))
        (jm_append_1 l_stringBuffer " VARCHAR(255) ,")
        (jm_append_1 l_stringBuffer (OrderHistoryData.jstatic_STATUS))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (OrderHistoryData.jstatic_CANCELINFO))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (OrderHistoryData.jstatic_CANCELTYPE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (OrderHistoryData.jstatic_SHIPPEDDATE))
        (jm_append_1 l_stringBuffer " BIGINT(19) UNSIGNED ,")
        (jm_append_1 l_stringBuffer (OrderHistoryData.jstatic_ORDERDATE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (OrderHistoryData.jstatic_TRANSDATE))
        (jm_append_1 l_stringBuffer " BIGINT(19) UNSIGNED ,")
        (jm_append_1 l_stringBuffer (OrderHistoryData.jstatic_CANCELDATE))
        (jm_append_1 l_stringBuffer " BIGINT(19) UNSIGNED ,")
        (jm_append_1 l_stringBuffer "PRIMARY KEY(")
        (jm_append_1 l_stringBuffer (slot-value l_entryData 'f_ID))
        (jm_append_1 l_stringBuffer ") )")
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_createTable_0) (cl-defgeneric jm_createTable_0 (this)))
(cl-defmethod jm_createTable_0 ((this OrderItemsEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_createTable_1) this (jm_createTableStatement_0 this))))))

    
(unless (fboundp 'jm_dropTable_0) (cl-defgeneric jm_dropTable_0 (this)))
(cl-defmethod jm_dropTable_0 ((this OrderItemsEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_dropTable_0) this)))))

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this OrderItemsEntity) l_values)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AbSqlBean) (function jm_insert_1) this l_values))))
(JR.inheritStatics "OrderItemsEntity" "AbSqlBean")
(JR.inheritStatics "OrderItemsEntity" "OrderItemsEntityInterface")


(JR.classPackage "OrderItemsEntity" "org.allbinary.data.tables.user.commerce.inventory.order")

