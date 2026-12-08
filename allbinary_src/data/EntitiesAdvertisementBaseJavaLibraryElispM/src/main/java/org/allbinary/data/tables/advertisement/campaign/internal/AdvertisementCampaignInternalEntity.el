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
;;;; package org.allbinary.data.tables.advertisement.campaign.internal

(defclass AdvertisementCampaignInternalEntity (AbSqlBean)
  ((f_logUtil :initform nil)
   (f_tableName :initform nil)))

(JR.registerInterfaces (quote AdvertisementCampaignInternalEntity) (quote (AdvertisementCampaignInternalEntityInterface )))

    
(defun AdvertisementCampaignInternalEntity.jnew_0 ()
  (let ((this (make-instance 'AdvertisementCampaignInternalEntity)))
    (AdvertisementCampaignInternalEntity.jinit_0 this)
    this))

(defun AdvertisementCampaignInternalEntity.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBean" 1 this (UserDbInitInfo.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_tableName) "adCampaignInternal") nil)
        (jm_setTableName_1 this (JR.lexicalField this 'f_tableName))))
  this)

    
(unless (fboundp 'jm_delete_1) (cl-defgeneric jm_delete_1 (this p1)))
(cl-defmethod jm_delete_1 ((this AdvertisementCampaignInternalEntity) l_value)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.superCall (quote AbSqlBean) (function jm_deleteWhere_2) this (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) l_value)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_delete))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_delete) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getCampaignsInStore_1) (cl-defgeneric jm_getCampaignsInStore_1 (this p1)))
(cl-defmethod jm_getCampaignsInStore_1 ((this AdvertisementCampaignInternalEntity) l_storeName)
  (let (l_keysAndValues l_hashMapVector l_vector l_size l_hashMap l_index)
    (cl-block jreturn
        (setf l_keysAndValues (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_keysAndValues (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) l_storeName)
        (setf l_hashMapVector (JR.superCall (quote AbSqlBean) (function jm_getRows_1) this l_keysAndValues))
        (setf l_vector (BasicArrayListD.jnew_0))
        (setf l_size (jm_size_0 l_hashMapVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_hashMap (jm_get_1 l_hashMapVector l_index))
            (if (not (null l_hashMap))
                (progn
                (jm_add_1 l_vector (AdvertisementCampaign.jnew_1 l_hashMap)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (AdvertisementCampaigns.jnew_1 l_vector)))))

    
(unless (fboundp 'jm_get_2) (cl-defgeneric jm_get_2 (this p1 p2)))
(cl-defmethod jm_get_2 ((this AdvertisementCampaignInternalEntity) l_storeName l_name)
  (let (l_keysAndValues l_hashMap)
    (cl-block jreturn
        (setf l_keysAndValues (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_keysAndValues (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) l_storeName)
        (jm_put_2 l_keysAndValues (slot-value (AdvertisementCampaignData.jm_getInstance_0) 'f_NAME) l_name)
        (setf l_hashMap (JR.superCall (quote AbSqlBean) (function jm_getRow_1) this l_keysAndValues))
        (if (not (null l_hashMap))
            (progn
            (cl-return-from jreturn (AdvertisementCampaign.jnew_1 l_hashMap)))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this AdvertisementCampaignInternalEntity) l_updatedValues)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AbSqlBean) (function jm_updateWhere_3) this (slot-value (jm_getInstance_0 (EntryData.jm_getInstance_0)) 'f_ID) (jm_get_1 l_updatedValues (slot-value (jm_getInstance_0 (EntryData.jm_getInstance_0)) 'f_ID)) l_updatedValues))))

    
(unless (fboundp 'jm_createTableStatement_0) (cl-defgeneric jm_createTableStatement_0 (this)))
(cl-defmethod jm_createTableStatement_0 ((this AdvertisementCampaignInternalEntity))
  (let (l_entryData l_advertisementCampaignData l_stringBuffer)
    (cl-block jreturn
        (setf l_entryData (jm_getInstance_0 (EntryData.jm_getInstance_0)))
        (setf l_advertisementCampaignData (AdvertisementCampaignData.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CREATE_TABLE))
        (jm_append_1 l_stringBuffer (jm_getTableName_0 this))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_START))
        (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringBuffer (slot-value l_entryData 'f_ID)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (slot-value l_advertisementCampaignData 'f_NAME)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (slot-value l_advertisementCampaignData 'f_DESCRIPTION)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (slot-value l_advertisementCampaignData 'f_CONFIG)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL)) (slot-value (TimeData.jm_getInstance_0) 'f_START)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (slot-value (TimeData.jm_getInstance_0) 'f_END)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (slot-value l_entryData 'f_TIMECREATED)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (slot-value l_entryData 'f_LASTMODIFIED)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_PRIMARY_KEY)) (slot-value l_entryData 'f_ID)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_END))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_createTable_0) (cl-defgeneric jm_createTable_0 (this)))
(cl-defmethod jm_createTable_0 ((this AdvertisementCampaignInternalEntity))
  (let (l_returnStr)
    (cl-block jreturn
        (setf l_returnStr (JR.superCall (quote AbSqlBean) (function jm_createTable_1) this (jm_createTableStatement_0 this)))
        (cl-return-from jreturn l_returnStr))))

    
(unless (fboundp 'jm_dropTable_0) (cl-defgeneric jm_dropTable_0 (this)))
(cl-defmethod jm_dropTable_0 ((this AdvertisementCampaignInternalEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_dropTable_0) this)))))

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this AdvertisementCampaignInternalEntity) l_values)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AbSqlBean) (function jm_insert_1) this l_values))))
(JR.inheritStatics "AdvertisementCampaignInternalEntity" "AbSqlBean")
(JR.inheritStatics "AdvertisementCampaignInternalEntity" "AdvertisementCampaignInternalEntityInterface")


(JR.classPackage "AdvertisementCampaignInternalEntity" "org.allbinary.data.tables.advertisement.campaign.internal")

