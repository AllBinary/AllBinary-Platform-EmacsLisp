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
;;;; package org.allbinary.business.init

(defclass InitSql (JObject)
  ((f_stringUtil :initform nil)
   (f_commonSeps :initform nil)
   (f_sqlTypeStrings :initform nil)
   (f_sqlStrings :initform nil)
   (f_stdUtil :initform nil)
   (f_INSERT :initform nil)
   (f_UPDATE :initform nil)
   (f_databaseConnectionInfoInterface :initform nil)
   (f_userid :initform nil)
   (f_password :initform nil)
   (f_tableName :initform nil)
   (f_conn :initform nil)
   (f_useridAndPassword :initform nil)
   (f_SUCCESS_SQL_STATEMENT :initform nil)
   (f_FAILED_SQL_STATEMENT :initform nil)
   (f_INIT_SQL :initform nil)
   (f_commonStrings :initform nil)
   (f_EQUAL_QUOTE :initform nil)
   (f_METHOD_GET_ROW :initform nil)
   (f_METHOD_UPDATE_WHERE :initform nil)
   (f_ROW_VALUE_LABEL :initform nil)
   (f_NO_RESULTS_IN_RESULT_SET :initform nil)
   (f_INSERT_END :initform nil)))

    
(defun InitSql.jnew_1 (l_databaseConnectionInfoInterface)
  (let ((this (make-instance 'InitSql)))
    (InitSql.jinit_1 this l_databaseConnectionInfoInterface)
    this))

(defun InitSql.jinit_1 (this l_databaseConnectionInfoInterface)
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_sqlTypeStrings) (SqlTypeStrings.jm_getInstance_0))
    (setf (slot-value this 'f_sqlStrings) (SqlStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stdUtil) (StdUtil.jm_getInstance_0))
    (setf (slot-value this 'f_INSERT) "insert")
    (setf (slot-value this 'f_UPDATE) "update")
    
    
    
    
    
    
    (setf (slot-value this 'f_SUCCESS_SQL_STATEMENT) (JR.unescape "Success\\nSQL Statement: "))
    (setf (slot-value this 'f_FAILED_SQL_STATEMENT) (JR.unescape "Failed\\nSQL Statement: "))
    (setf (slot-value this 'f_INIT_SQL) "InitSql")
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_EQUAL_QUOTE) (JR.unescape "=\\\""))
    (setf (slot-value this 'f_METHOD_GET_ROW) "getRow()")
    (setf (slot-value this 'f_METHOD_UPDATE_WHERE) "updateWhere()")
    (setf (slot-value this 'f_ROW_VALUE_LABEL) "Row Value: ")
    (setf (slot-value this 'f_NO_RESULTS_IN_RESULT_SET) "No Results in ResultSet")
    (setf (slot-value this 'f_INSERT_END) "')")
  (let ()
    (cl-block jreturn
        (jm_setDatabaseConnectionInfoInterface_1 this l_databaseConnectionInfoInterface)))
  this)

    
(unless (fboundp 'jm_setTable_1) (cl-defgeneric jm_setTable_1 (this p1)))
(cl-defmethod jm_setTable_1 ((this InitSql) l_tableName)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_tableName) l_tableName))))

    
(unless (fboundp 'jm_setDatabaseConnectionInfoInterface_1) (cl-defgeneric jm_setDatabaseConnectionInfoInterface_1 (this p1)))
(cl-defmethod jm_setDatabaseConnectionInfoInterface_1 ((this InitSql) l_databaseConnectionInfoInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_databaseConnectionInfoInterface) l_databaseConnectionInfoInterface))))

    
(unless (fboundp 'jm_createTable_1) (cl-defgeneric jm_createTable_1 (this p1)))
(cl-defmethod jm_createTable_1 ((this InitSql) l_tableData)
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Creating Table: ")
            (jm_append_1 l_stringBuffer l_tableData)
            (PreLogUtil.jm_put_3 (jm_toString_0 l_stringBuffer) (JR.lexicalField this 'f_INIT_SQL) "createTable()")
            (jm_executeSQLStatement_1 this l_tableData)
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (PreLogUtil.jm_putOE_4 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) (JR.lexicalField this 'f_INIT_SQL) "createTable()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_dropTable_0) (cl-defgeneric jm_dropTable_0 (this)))
(cl-defmethod jm_dropTable_0 ((this InitSql))
  (let (l_sqlStatement)
    (cl-block jreturn
        (setf l_sqlStatement (JR.concat (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_DROP_TABLE) (JR.lexicalField this 'f_tableName)))
        (condition-case jcaught (progn
            (jm_executeSQLStatement_1 this l_sqlStatement)
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (PreLogUtil.jm_putOE_4 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) (JR.lexicalField this 'f_INIT_SQL) "dropTables()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getRow_1) (cl-defgeneric jm_getRow_1 (this p1)))
(cl-defmethod jm_getRow_1 ((this InitSql) l_keysAndValues)
  (let (l_stringBuffer l_result l_set l_keyArray l_size l_key l_value l_i l_sqlStatement l_rset l_resultSetMetaData l_columnCount l_columnName l_field l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SELECT_ALL_FROM))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_tableName))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_WHERE))
        (condition-case jcaught (progn
            (setf l_result nil)
            (setf l_set (jm_keySet_0 l_keysAndValues))
            (setf l_keyArray (jm_toArray_0 l_set))
            (setf l_size (length l_keyArray))
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i l_size)
                    (cl-block jcontinue
                (setf l_key (aref l_keyArray l_i))
                (setf l_value (JR.newString (jm_get_1 l_keysAndValues l_key)))
                (jm_append_1 l_stringBuffer l_key)
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_EQUAL_QUOTE))
                (jm_append_1 l_stringBuffer (jm_getValue_1 this l_value))
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CLOSE_QUOTE))
                (if (< l_i (JR.i32 (- l_size 1)))
                    (progn
                    (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_AND)))))
                    (setf l_i (JR.i32 (+ l_i 1))))))
            (setf l_sqlStatement (jm_toString_0 l_stringBuffer))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (PreLogUtil.jm_put_3 (JR.concat (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SQL_STATEMENT_LABEL) l_sqlStatement) (JR.lexicalField this 'f_INIT_SQL) (JR.lexicalField this 'f_METHOD_GET_ROW))))
            (setf l_rset (jm_executeSQLStatement_1 this l_sqlStatement))
            (setf l_resultSetMetaData (jm_getMetaData_0 l_rset))
            (cl-block jbreak (while (jm_next_0 l_rset)
                    (cl-block jcontinue
                (setf l_result (jm_createHashMap_0 (JR.lexicalField this 'f_stdUtil)))
                (setf l_columnCount (jm_getColumnCount_0 l_resultSetMetaData))
                (progn
                    (setf l_index 1)
                    (cl-block jbreak (while (<= l_index l_columnCount)
                        (cl-block jcontinue
                    (setf l_columnName (jm_getColumnName_1 l_resultSetMetaData l_index))
                    (setf l_field (jm_getString_1 l_rset l_columnName))
                    (jm_put_2 l_result l_columnName l_field))
                        (setf l_index (JR.i32 (+ l_index 1))))))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                    (progn
                    (PreLogUtil.jm_put_3 (JR.concat (JR.lexicalField this 'f_ROW_VALUE_LABEL) (jm_toString_0 l_result)) (JR.lexicalField this 'f_INIT_SQL) (JR.lexicalField this 'f_METHOD_GET_ROW))))
                (cl-return-from jreturn l_result))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (PreLogUtil.jm_put_3 (JR.lexicalField this 'f_NO_RESULTS_IN_RESULT_SET) (JR.lexicalField this 'f_INIT_SQL) (JR.lexicalField this 'f_METHOD_GET_ROW))))
            (cl-return-from jreturn nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (PreLogUtil.jm_putOE_4 (JR.concat (JR.lexicalField this 'f_FAILED_SQL_STATEMENT) (JR.str l_stringBuffer)) (JR.lexicalField this 'f_INIT_SQL) (JR.lexicalField this 'f_METHOD_GET_ROW) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_updateWhere_3) (cl-defgeneric jm_updateWhere_3 (this p1 p2 p3)))
(cl-defmethod jm_updateWhere_3 ((this InitSql) l_key l_value l_updatedKeyValuePairs)
  (let (l_stringBuffer l_columnArray l_size l_columnName l_columnValue l_i l_sqlStatement)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_UPDATE))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_tableName))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SET))
        (condition-case jcaught (progn
            (setf l_columnArray (jm_toArray_0 (jm_keySet_0 l_updatedKeyValuePairs)))
            (setf l_size (length l_columnArray))
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i l_size)
                    (cl-block jcontinue
                (setf l_columnName (JR.toString (aref l_columnArray l_i)))
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
                (jm_append_1 l_stringBuffer l_columnName)
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_EQUAL_QUOTE))
                (setf l_columnValue (jm_get_1 l_updatedKeyValuePairs l_columnName))
                (if (null l_columnValue)
                    (progn
                    (setf l_columnValue (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))
                    (progn
                    nil))
                (jm_append_1 l_stringBuffer (jm_getValue_1 this l_columnValue))
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CLOSE_QUOTE))
                (if (< l_i (JR.i32 (- l_size 1)))
                    (progn
                    (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_COMMA)))))
                    (setf l_i (JR.i32 (+ l_i 1))))))
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_WHERE))
            (jm_append_1 l_stringBuffer l_key)
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_EQUAL_QUOTE))
            (jm_append_1 l_stringBuffer (jm_getValue_1 this l_value))
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CLOSE_QUOTE))
            (setf l_sqlStatement (jm_toString_0 l_stringBuffer))
            (jm_executeSQLStatement_1 this l_sqlStatement)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (PreLogUtil.jm_put_3 (JR.concat (JR.lexicalField this 'f_SUCCESS_SQL_STATEMENT) l_sqlStatement) (JR.lexicalField this 'f_INIT_SQL) (JR.lexicalField this 'f_METHOD_UPDATE_WHERE))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (PreLogUtil.jm_putOE_4 (JR.concat (JR.lexicalField this 'f_FAILED_SQL_STATEMENT) (JR.str l_stringBuffer)) (JR.lexicalField this 'f_INIT_SQL) (JR.lexicalField this 'f_METHOD_UPDATE_WHERE) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this InitSql) l_values)
  (let (l_stringBuffer l_size l_value l_i l_sqlStatement)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_INSERT_INTO))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_tableName))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_VALUES))
        (condition-case jcaught (progn
            (setf l_size (jm_size_0 l_values))
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i (JR.i32 (- l_size 1)))
                    (cl-block jcontinue
                (setf l_value (jm_getValue_1 this (jm_get_1 l_values l_i)))
                (jm_append_1 l_stringBuffer l_value)
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SINGLE_QUOTE_COMMA_SEP)))
                    (setf l_i (JR.i32 (+ l_i 1))))))
            (setf l_value (jm_getValue_1 this (jm_get_1 l_values (JR.i32 (- (jm_size_0 l_values) 1)))))
            (jm_append_1 l_stringBuffer l_value)
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_INSERT_END))
            (setf l_sqlStatement (jm_toString_0 l_stringBuffer))
            (jm_executeSQLStatement_1 this l_sqlStatement)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (PreLogUtil.jm_put_3 (JR.concat (JR.lexicalField this 'f_SUCCESS_SQL_STATEMENT) l_sqlStatement) (JR.lexicalField this 'f_INIT_SQL) (JR.lexicalField this 'f_INSERT))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (PreLogUtil.jm_putOE_4 (JR.concat (JR.lexicalField this 'f_FAILED_SQL_STATEMENT) (jm_toString_0 l_stringBuffer)) (JR.lexicalField this 'f_INIT_SQL) (JR.lexicalField this 'f_INSERT) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getValue_1) (cl-defgeneric jm_getValue_1 (this p1)))
(cl-defmethod jm_getValue_1 ((this InitSql) l_value)
  (let ()
    (cl-block jreturn
        (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_value)
            (progn
            (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))
            (progn
            (cl-return-from jreturn l_value))))))

    
(unless (fboundp 'jm_executeSQLStatement_1) (cl-defgeneric jm_executeSQLStatement_1 (this p1)))
(cl-defmethod jm_executeSQLStatement_1 ((this InitSql) l_statement)
  (let (l_stmt l_rset)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (null (JR.lexicalField this 'f_conn))
                (progn
                (jm_initialize_0 this)))
            (setf l_stmt (jm_createStatement_0 (JR.lexicalField this 'f_conn)))
            (jm_execute_1 l_stmt l_statement)
            (setf l_rset (jm_getResultSet_0 l_stmt))
            (jm_close_0 l_stmt)
            (cl-return-from jreturn l_rset)) (error (cond
 ((JR.catchMatches jcaught (quote (SQLException ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (PreLogUtil.jm_putOE_4 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) (JR.lexicalField this 'f_INIT_SQL) "executeSQLStatement()" l_e)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (PreLogUtil.jm_putOE_4 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) (JR.lexicalField this 'f_INIT_SQL) "executeSQLStatement()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_createConnection_0) (cl-defgeneric jm_createConnection_0 (this)))
(cl-defmethod jm_createConnection_0 ((this InitSql))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (eq (JR.lexicalField this 'f_useridAndPassword) t)
                (progn
                (setf (JR.lexicalField this 'f_conn) (DriverManager.jm_getConnection_3 (jm_getUrl_0 (JR.lexicalField this 'f_databaseConnectionInfoInterface)) (JR.lexicalField this 'f_userid) (JR.lexicalField this 'f_password))))
                (progn
                (setf (JR.lexicalField this 'f_conn) (DriverManager.jm_getConnection_1 (jm_getUrl_0 (JR.lexicalField this 'f_databaseConnectionInfoInterface))))))) (error (cond
 ((JR.catchMatches jcaught (quote (SQLException ))) (let ((l_se (JR.caught jcaught)))
            (PreLogUtil.jm_putOE_4 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) (JR.lexicalField this 'f_INIT_SQL) "createConnection()" l_se)
            (JR.throw l_se))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_initialize_0) (cl-defgeneric jm_initialize_0 (this)))
(cl-defmethod jm_initialize_0 ((this InitSql))
  (let (l_jdbcDriver)
    (cl-block jreturn
        (condition-case jcaught (progn
            (condition-case jcaught (progn
                (setf l_jdbcDriver (jm_getJdbcDriver_0 (JR.lexicalField this 'f_databaseConnectionInfoInterface)))
                (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Loading DbConnnectionInfo: ") (JR.className (JR.lexicalField this 'f_databaseConnectionInfoInterface))) " Driver: ") l_jdbcDriver)) (JR.lexicalField this 'f_INIT_SQL) "initialize()")
                (jm_newInstance_0 (Class.jm_forName_1 l_jdbcDriver))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                    (progn
                    (PreLogUtil.jm_putOE_4 (JR.concat "LoadDriver Failed: " (jm_getJdbcDriver_0 (JR.lexicalField this 'f_databaseConnectionInfoInterface))) (JR.lexicalField this 'f_INIT_SQL) "initialize()" l_e)))
                (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (if (and (null (JR.lexicalField this 'f_userid)) (null (JR.lexicalField this 'f_password)))
                (progn
                (setf (JR.lexicalField this 'f_useridAndPassword) t)))
            (jm_createConnection_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_se (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (PreLogUtil.jm_putOE_4 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) (JR.lexicalField this 'f_INIT_SQL) "initialize()" l_se)))
            (JR.throw l_se))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getDatabaseConnectionInfoInterface_0) (cl-defgeneric jm_getDatabaseConnectionInfoInterface_0 (this)))
(cl-defmethod jm_getDatabaseConnectionInfoInterface_0 ((this InitSql))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_databaseConnectionInfoInterface)))))


(JR.classPackage "InitSql" "org.allbinary.business.init")

