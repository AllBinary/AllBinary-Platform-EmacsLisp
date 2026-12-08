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
;;;; package org.allbinary.data.tables.log

(defclass LogTableEntity (AbSqlBean)
  ((f_tableName :initform nil)))

(JR.registerInterfaces (quote LogTableEntity) (quote (LogTableEntityInterface )))

    
(defun LogTableEntity.jnew_0 ()
  (let ((this (make-instance 'LogTableEntity)))
    (LogTableEntity.jinit_0 this)
    this))

(defun LogTableEntity.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBean" 1 this (LogDbInitInfo.jnew_0))
    (setf (slot-value this 'f_tableName) "log") nil)
        (jm_setTableName_1 this (JR.lexicalField this 'f_tableName))))
  this)

    
(unless (fboundp 'jm_createTableStatement_0) (cl-defgeneric jm_createTableStatement_0 (this)))
(cl-defmethod jm_createTableStatement_0 ((this LogTableEntity))
  (let (l_abeHttpRequestInfoData l_stringBuffer)
    (cl-block jreturn
        (setf l_abeHttpRequestInfoData (AbeHttpRequestInfoData.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CREATE_TABLE)) (JR.lexicalField this 'f_tableName)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_START)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_ID)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (slot-value l_abeHttpRequestInfoData 'f_HTTP_USER_AGENT)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (slot-value l_abeHttpRequestInfoData 'f_REMOTE_HOST)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (slot-value l_abeHttpRequestInfoData 'f_REMOTE_ADDRESS)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (slot-value l_abeHttpRequestInfoData 'f_REQUEST_FILE_PATH)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (slot-value l_abeHttpRequestInfoData 'f_REMOTE_PORT)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_INT_UNSIGNED_NOT_NULL)) (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_PRIMARY_KEY)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_ID)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_END))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_createTable_0) (cl-defgeneric jm_createTable_0 (this)))
(cl-defmethod jm_createTable_0 ((this LogTableEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_createTable_1) this (jm_createTableStatement_0 this))))))

    
(unless (fboundp 'jm_deleteWhere_2) (cl-defgeneric jm_deleteWhere_2 (this p1 p2)))
(cl-defmethod jm_deleteWhere_2 ((this LogTableEntity) l_key l_value)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AbSqlBean) (function jm_deleteWhere_2) this l_key l_value))))

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this LogTableEntity) l_values)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AbSqlBean) (function jm_insert_1) this l_values))))

    
(unless (fboundp 'jm_dropTable_0) (cl-defgeneric jm_dropTable_0 (this)))
(cl-defmethod jm_dropTable_0 ((this LogTableEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_dropTable_0) this)))))
(JR.inheritStatics "LogTableEntity" "AbSqlBean")
(JR.inheritStatics "LogTableEntity" "LogTableEntityInterface")


(JR.classPackage "LogTableEntity" "org.allbinary.data.tables.log")

