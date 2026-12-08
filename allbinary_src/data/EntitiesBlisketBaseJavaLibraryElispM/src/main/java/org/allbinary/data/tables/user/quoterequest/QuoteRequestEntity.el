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
;;;; package org.allbinary.data.tables.user.quoterequest

(defclass QuoteRequestEntity (AbSqlBean)
  ((f_logUtil :initform nil)
   (f_tableName :initform nil)))

(JR.registerInterfaces (quote QuoteRequestEntity) (quote (QuoteRequestEntityInterface )))

    
(defun QuoteRequestEntity.jnew_0 ()
  (let ((this (make-instance 'QuoteRequestEntity)))
    (QuoteRequestEntity.jinit_0 this)
    this))

(defun QuoteRequestEntity.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBean" 1 this (UserDbInitInfo.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_tableName) "quoterequest") nil)
        (jm_setTableName_1 this (JR.lexicalField this 'f_tableName))))
  this)

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this QuoteRequestEntity) l_values)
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

    
(unless (fboundp 'jm_get_2) (cl-defgeneric jm_get_2 (this p1 p2)))
(cl-defmethod jm_get_2 ((this QuoteRequestEntity) l_userName l_id)
  (let (l_row l_quoteRequestHashMap)
    (cl-block jreturn
        (setf l_row (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_row (UserData.jstatic_USERNAME) l_userName)
        (jm_put_2 l_row (slot-value (QuoteRequestData.jm_getInstance_0) 'f_ID) (JR.str l_id))
        (setf l_quoteRequestHashMap (JR.superCall (quote AbSqlBean) (function jm_getRow_1) this l_row))
        (if (not (null l_quoteRequestHashMap))
            (progn
            (cl-return-from jreturn (QuoteRequest.jnew_1 l_quoteRequestHashMap)))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_getIds_1) (cl-defgeneric jm_getIds_1 (this p1)))
(cl-defmethod jm_getIds_1 ((this QuoteRequestEntity) l_userName)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_getColumnWhere_3) this (slot-value (QuoteRequestData.jm_getInstance_0) 'f_ID) (UserData.jstatic_USERNAME) l_userName)))))

    
(unless (fboundp 'jm_deleteWhere_2) (cl-defgeneric jm_deleteWhere_2 (this p1 p2)))
(cl-defmethod jm_deleteWhere_2 ((this QuoteRequestEntity) l_key l_value)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.superCall (quote AbSqlBean) (function jm_deleteWhere_2) this l_key l_value)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this "deleteWhere")))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "deleteWhere" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_createTableStatement_0) (cl-defgeneric jm_createTableStatement_0 (this)))
(cl-defmethod jm_createTableStatement_0 ((this QuoteRequestEntity))
  (let (l_quoteRequestData l_stringBuffer)
    (cl-block jreturn
        (setf l_quoteRequestData (QuoteRequestData.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 (jm_append_1 (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CREATE_TABLE)) (JR.lexicalField this 'f_tableName)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_START))
        (jm_append_1 (jm_append_1 l_stringBuffer (slot-value l_quoteRequestData 'f_ID)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (UserData.jstatic_USERNAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_quoteRequestData 'f_PROJECT_INFO))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_quoteRequestData 'f_CUSTOMER_COMMENTS))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_quoteRequestData 'f_BUDGET))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_quoteRequestData 'f_TIMEFRAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_quoteRequestData 'f_COMMENTS))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_PRIMARY_KEY))
        (jm_append_1 l_stringBuffer (slot-value l_quoteRequestData 'f_ID))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_END))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_createTable_0) (cl-defgeneric jm_createTable_0 (this)))
(cl-defmethod jm_createTable_0 ((this QuoteRequestEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_createTable_1) this (jm_createTableStatement_0 this))))))

    
(unless (fboundp 'jm_dropTable_0) (cl-defgeneric jm_dropTable_0 (this)))
(cl-defmethod jm_dropTable_0 ((this QuoteRequestEntity))
  (let (l_result)
    (cl-block jreturn
        (setf l_result (JR.newString (JR.superCall (quote AbSqlBean) (function jm_dropTable_0) this)))
        (cl-return-from jreturn l_result))))

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this QuoteRequestEntity) l_userName l_updatedValues)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AbSqlBean) (function jm_updateWhere_3) this (UserData.jstatic_USERNAME) l_userName l_updatedValues))))
(JR.inheritStatics "QuoteRequestEntity" "AbSqlBean")
(JR.inheritStatics "QuoteRequestEntity" "QuoteRequestEntityInterface")


(JR.classPackage "QuoteRequestEntity" "org.allbinary.data.tables.user.quoterequest")

