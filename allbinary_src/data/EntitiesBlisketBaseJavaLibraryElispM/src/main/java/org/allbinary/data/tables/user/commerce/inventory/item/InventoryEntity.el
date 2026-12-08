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
;;;; package org.allbinary.data.tables.user.commerce.inventory.item

(defclass InventoryEntity (AbSqlBean)
  ((f_logUtil :initform nil)
   (f_basicItemData :initform nil)
   (f_tableName :initform nil)))

(JR.registerInterfaces (quote InventoryEntity) (quote (InventoryEntityInterface )))

    
(defun InventoryEntity.jnew_0 ()
  (let ((this (make-instance 'InventoryEntity)))
    (InventoryEntity.jinit_0 this)
    this))

(defun InventoryEntity.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBean" 1 this (InventoryDbInitInfo.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
    (setf (slot-value this 'f_tableName) "basicinventory") nil)
        (jm_setTableName_1 this (JR.lexicalField this 'f_tableName))))
  this)

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this InventoryEntity) l_values)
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

    
(unless (fboundp 'jm_delete_1) (cl-defgeneric jm_delete_1 (this p1)))
(cl-defmethod jm_delete_1 ((this InventoryEntity) l_value)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.superCall (quote AbSqlBean) (function jm_deleteWhere_2) this (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID) l_value)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_delete))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_delete) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getItems_1) (cl-defgeneric jm_getItems_1 (this p1)))
(cl-defmethod jm_getItems_1 ((this InventoryEntity) l_storeFrontInterface)
  (let (l_itemVector l_keysAndValues l_itemHashMapVector l_size l_itemHashMap l_category l_i)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Getting Items For: " (jm_getName_0 l_storeFrontInterface)) this "getItems")))
        (setf l_itemVector (BasicArrayListD.jnew_0))
        (setf l_keysAndValues (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_itemHashMapVector (JR.superCall (quote AbSqlBean) (function jm_getRows_1) this l_keysAndValues))
        (setf l_size (jm_size_0 l_itemHashMapVector))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_itemHashMap (jm_get_1 l_itemHashMapVector l_i))
            (if (not (null l_itemHashMap))
                (progn
                (setf l_category (jm_get_1 l_itemHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_CATEGORY)))
                (if (and (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_category)) (JR.startsWith l_category (jm_getCategoryPath_0 l_storeFrontInterface)))
                    (progn
                    (jm_add_1 l_itemVector (BasicItem.jnew_1 l_itemHashMap)))))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_itemVector))))

    
(unless (fboundp 'jm_getItem_1) (cl-defgeneric jm_getItem_1 (this p1)))
(cl-defmethod jm_getItem_1 ((this InventoryEntity) l_id)
  (let (l_keysAndValues l_itemHashMap)
    (cl-block jreturn
        (setf l_keysAndValues (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_keysAndValues (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID) l_id)
        (setf l_itemHashMap (JR.superCall (quote AbSqlBean) (function jm_getRow_1) this l_keysAndValues))
        (if (not (null l_itemHashMap))
            (progn
            (cl-return-from jreturn (BasicItem.jnew_1 l_itemHashMap)))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_getWeight_1) (cl-defgeneric jm_getWeight_1 (this p1)))
(cl-defmethod jm_getWeight_1 ((this InventoryEntity) l_id)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_getField_3) this (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID) l_id (slot-value (JR.lexicalField this 'f_basicItemData) 'f_WEIGHT))))))

    
(unless (fboundp 'jm_createTableStatement_0) (cl-defgeneric jm_createTableStatement_0 (this)))
(cl-defmethod jm_createTableStatement_0 ((this InventoryEntity))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CREATE_TABLE))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_tableName))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_START))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_NUMBER))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_INBASKETS))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_WEIGHT))
        (jm_append_1 l_stringBuffer " VARCHAR(20) NOT NULL,")
        (jm_append_1 l_stringBuffer (slot-value (EntryData.jm_getInstance_0) 'f_ENABLE))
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
        (jm_append_1 l_stringBuffer (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_PRICE))
        (jm_append_1 l_stringBuffer " VARCHAR(20) NOT NULL,")
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_COMMENT))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_CUSTOMS))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_DOWNLOADS))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_GROUPS))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_OPTIONS))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_PERMISSIONS))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_SPECIALS))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_PRIMARY_KEY))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_END))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_createTable_0) (cl-defgeneric jm_createTable_0 (this)))
(cl-defmethod jm_createTable_0 ((this InventoryEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_createTable_1) this (jm_createTableStatement_0 this))))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this InventoryEntity) l_updatedValues)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AbSqlBean) (function jm_updateWhere_3) this (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID) (jm_get_1 l_updatedValues (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID)) l_updatedValues))))

    
(unless (fboundp 'jm_dropTable_0) (cl-defgeneric jm_dropTable_0 (this)))
(cl-defmethod jm_dropTable_0 ((this InventoryEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_dropTable_0) this)))))

    
(unless (fboundp 'jm_deleteWhere_2) (cl-defgeneric jm_deleteWhere_2 (this p1 p2)))
(cl-defmethod jm_deleteWhere_2 ((this InventoryEntity) l_key l_value)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AbSqlBean) (function jm_deleteWhere_2) this l_key l_value))))
(JR.inheritStatics "InventoryEntity" "AbSqlBean")
(JR.inheritStatics "InventoryEntity" "InventoryEntityInterface")


(JR.classPackage "InventoryEntity" "org.allbinary.data.tables.user.commerce.inventory.item")

