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
;;;; package org.allbinary.data.tables.context.module.storefronts

(defclass StoreFrontsEntity (AbSqlBean)
  ((f_logUtil :initform nil)
   (f_tableName :initform nil)))

(JR.registerInterfaces (quote StoreFrontsEntity) (quote (StoreFrontsEntityInterface )))

    
(defun StoreFrontsEntity.jnew_0 ()
  (let ((this (make-instance 'StoreFrontsEntity)))
    (StoreFrontsEntity.jinit_0 this)
    this))

(defun StoreFrontsEntity.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBean" 1 this (UserDbInitInfo.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_tableName) "storefronts") nil)
        (jm_setTableName_1 this (JR.lexicalField this 'f_tableName))))
  this)

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this StoreFrontsEntity) l_values)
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
(cl-defmethod jm_delete_1 ((this StoreFrontsEntity) l_value)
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

    
(unless (fboundp 'jm_getStoreFrontInterface_1) (cl-defgeneric jm_getStoreFrontInterface_1 (this p1)))
(cl-defmethod jm_getStoreFrontInterface_1 ((this StoreFrontsEntity) l_name)
  (let (l_keysAndValues l_storeHashMap)
    (cl-block jreturn
        (setf l_keysAndValues (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_keysAndValues (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) l_name)
        (setf l_storeHashMap (JR.superCall (quote AbSqlBean) (function jm_getRow_1) this l_keysAndValues))
        (if (not (null l_storeHashMap))
            (progn
            (cl-return-from jreturn (StoreFront.jnew_1 l_storeHashMap)))
            (progn
            (cl-return-from jreturn (StoreFront.jnew_0)))))))

    
(unless (fboundp 'jm_getStoreFrontNames_0) (cl-defgeneric jm_getStoreFrontNames_0 (this)))
(cl-defmethod jm_getStoreFrontNames_0 ((this StoreFrontsEntity))
  (let (l_storeFrontNames)
    (cl-block jreturn
        (setf l_storeFrontNames (JR.superCall (quote AbSqlBean) (function jm_getColumn_1) this (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)))
        (cl-return-from jreturn l_storeFrontNames))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this StoreFrontsEntity) l_updatedValues)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AbSqlBean) (function jm_updateWhere_3) this (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) (jm_get_1 l_updatedValues (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)) l_updatedValues))))

    
(unless (fboundp 'jm_createTableStatement_0) (cl-defgeneric jm_createTableStatement_0 (this)))
(cl-defmethod jm_createTableStatement_0 ((this StoreFrontsEntity))
  (let (l_storeFrontData l_stringBuffer)
    (cl-block jreturn
        (setf l_storeFrontData (StoreFrontData.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CREATE_TABLE))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_tableName))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_START))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_NAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_SIXTY_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_HOMEHOSTNAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_HOMEHOSTNAMEPATH))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_HOSTNAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_HOSTNAMEPATH))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_TESTHOMEHOSTNAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_TESTHOMEHOSTNAMEPATH))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_TESTHOSTNAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_TESTHOSTNAMEPATH))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_IMAGEPATH))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_STATICPATH))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_CATEGORYPATH))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_INVENTORYCONTROL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_CONFIGURATION))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_SUBSTORES))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_TAGLOCATION))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_PACKAGELOCATION))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_FTP))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_FTPPATH))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_FTPUSERNAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_FTPPASSWORD))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_TESTFTP))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_TESTFTPPATH))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_TESTFTPUSERNAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_TESTFTPPASSWORD))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (jm_getInstance_0 (EntryData.jm_getInstance_0)) 'f_LASTMODIFIED))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_PRIMARY_KEY))
        (jm_append_1 l_stringBuffer (slot-value l_storeFrontData 'f_NAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_END))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_createTable_0) (cl-defgeneric jm_createTable_0 (this)))
(cl-defmethod jm_createTable_0 ((this StoreFrontsEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_createTable_1) this (jm_createTableStatement_0 this))))))

    
(unless (fboundp 'jm_dropTable_0) (cl-defgeneric jm_dropTable_0 (this)))
(cl-defmethod jm_dropTable_0 ((this StoreFrontsEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_dropTable_0) this)))))
(JR.inheritStatics "StoreFrontsEntity" "AbSqlBean")
(JR.inheritStatics "StoreFrontsEntity" "StoreFrontsEntityInterface")


(JR.classPackage "StoreFrontsEntity" "org.allbinary.data.tables.context.module.storefronts")

