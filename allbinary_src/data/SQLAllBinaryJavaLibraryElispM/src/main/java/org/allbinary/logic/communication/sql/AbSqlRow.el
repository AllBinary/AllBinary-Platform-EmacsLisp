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
;;;; package org.allbinary.logic.communication.sql

(defclass AbSqlRow (AbSqlColumn)
  ((f_logUtil :initform nil)
   (f_EQUAL_QUOTE :initform nil)
   (f_ESCAPE_QUOTES :initform nil)
   (f_GET_ROW :initform nil)
   (f_METHOD_GET_ROW :initform nil)
   (f_METHOD_GET_ROWS :initform nil)
   (f_METHOD_GET_ALL_ROWS :initform nil)
   (f_METHOD_UPDATE_WHERE :initform nil)
   (f_METHOD_GET_ROWS_WHERE_BETWEEN :initform nil)
   (f_METHOD_DELETE_WHERE :initform nil)
   (f_ROW_VALUE_LABEL :initform nil)
   (f_ROW_VALUES_LABEL :initform nil)
   (f_NO_RESULTS_IN_RESULT_SET :initform nil)
   (f_COLUMN_NAME_LABEL :initform nil)
   (f_INSERT_END :initform nil)))

    
(defun AbSqlRow.jnew_1 (l_databaseConnectionInfoInterface)
  (let ((this (make-instance 'AbSqlRow)))
    (AbSqlRow.jinit_1 this l_databaseConnectionInfoInterface)
    this))

(defun AbSqlRow.jinit_1 (this l_databaseConnectionInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlColumn" 1 this l_databaseConnectionInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_EQUAL_QUOTE) (JR.unescape "=\\\""))
    (setf (slot-value this 'f_ESCAPE_QUOTES) (JR.unescape "\\\\\\\""))
    (setf (slot-value this 'f_GET_ROW) "Row Value: ")
    (setf (slot-value this 'f_METHOD_GET_ROW) "getRow()")
    (setf (slot-value this 'f_METHOD_GET_ROWS) "getRows()")
    (setf (slot-value this 'f_METHOD_GET_ALL_ROWS) "getAllRows()")
    (setf (slot-value this 'f_METHOD_UPDATE_WHERE) "updateWhere()")
    (setf (slot-value this 'f_METHOD_GET_ROWS_WHERE_BETWEEN) "getRowsWhereBetween()")
    (setf (slot-value this 'f_METHOD_DELETE_WHERE) "deleteWhere()")
    (setf (slot-value this 'f_ROW_VALUE_LABEL) "Row Value: ")
    (setf (slot-value this 'f_ROW_VALUES_LABEL) "Row Values: ")
    (setf (slot-value this 'f_NO_RESULTS_IN_RESULT_SET) "No Results in ResultSet")
    (setf (slot-value this 'f_COLUMN_NAME_LABEL) "columnName: ")
    (setf (slot-value this 'f_INSERT_END) "')") nil)))
  this)

    
(unless (fboundp 'jm_getValue_1) (cl-defgeneric jm_getValue_1 (this p1)))
(cl-defmethod jm_getValue_1 ((this AbSqlRow) l_value)
  (let ()
    (cl-block jreturn
        (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_value)
            (progn
            (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))
            (progn
            (cl-return-from jreturn l_value))))))

    
(unless (fboundp 'jm_updateWhere_3) (cl-defgeneric jm_updateWhere_3 (this p1 p2 p3)))
(cl-defmethod jm_updateWhere_3 ((this AbSqlRow) l_key l_value l_updatedKeyValuePairs)
  (let (l_stringBuffer l_keyArray l_size l_columnName l_columnValue l_i l_sqlStatement)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_UPDATE))
        (jm_append_1 l_stringBuffer (jm_getTableName_0 this))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SET))
        (condition-case jcaught (progn
            (setf l_keyArray (jm_toArray_0 (jm_keySet_0 l_updatedKeyValuePairs)))
            (setf l_size (length l_keyArray))
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i l_size)
                    (cl-block jcontinue
                (setf l_columnName (JR.toString (aref l_keyArray l_i)))
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
                (jm_append_1 l_stringBuffer l_columnName)
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_EQUAL_QUOTE))
                (setf l_columnValue (jm_get_1 l_updatedKeyValuePairs l_columnName))
                (if (null l_columnValue)
                    (progn
                    (setf l_columnValue (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))
                    (progn
                    (setf l_columnValue (jm_all_1 (Replace.jnew_2 (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CLOSE_QUOTE) (JR.lexicalField this 'f_ESCAPE_QUOTES)) l_columnValue))))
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
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_SUCCESS_SQL_STATEMENT)) l_sqlStatement) this (JR.lexicalField this 'f_METHOD_UPDATE_WHERE))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.i32 (+ (JR.lexicalField this 'f_FAILED_SQL_STATEMENT) l_stringBuffer)) this (JR.lexicalField this 'f_METHOD_UPDATE_WHERE) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_updateWhere_2) (cl-defgeneric jm_updateWhere_2 (this p1 p2)))
(cl-defmethod jm_updateWhere_2 ((this AbSqlRow) l_whereKeyValuePairs l_updatedKeyValuePairs)
  (let (l_stringBuffer l_keyArray l_size l_columnName l_columnValue l_i l_set l_keyArray2 l_size2 l_key l_value l_sqlStatement)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_UPDATE))
        (jm_append_1 l_stringBuffer (jm_getTableName_0 this))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SET))
        (condition-case jcaught (progn
            (setf l_keyArray (jm_toArray_0 (jm_keySet_0 l_updatedKeyValuePairs)))
            (setf l_size (length l_keyArray))
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i l_size)
                    (cl-block jcontinue
                (setf l_columnName (JR.toString (aref l_keyArray l_i)))
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
                (jm_append_1 l_stringBuffer l_columnName)
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_EQUAL_QUOTE))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_COLUMN_NAME_LABEL) l_columnName) this (JR.lexicalField this 'f_METHOD_UPDATE_WHERE))))
                (setf l_columnValue (jm_get_1 l_updatedKeyValuePairs l_columnName))
                (if (null l_columnValue)
                    (progn
                    (setf l_columnValue (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))
                    (progn
                    (setf l_columnValue (jm_all_1 (Replace.jnew_2 (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CLOSE_QUOTE) (JR.lexicalField this 'f_ESCAPE_QUOTES)) l_columnValue))))
                (jm_append_1 l_stringBuffer (jm_getValue_1 this l_columnValue))
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CLOSE_QUOTE))
                (if (< l_i (JR.i32 (- l_size 1)))
                    (progn
                    (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_COMMA)))))
                    (setf l_i (JR.i32 (+ l_i 1))))))
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_WHERE))
            (setf l_set (jm_keySet_0 l_whereKeyValuePairs))
            (setf l_keyArray2 (jm_toArray_0 l_set))
            (setf l_size2 (length l_keyArray2))
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i l_size2)
                    (cl-block jcontinue
                (setf l_key (aref l_keyArray2 l_i))
                (setf l_value (jm_get_1 l_whereKeyValuePairs l_key))
                (progn
                    (jm_append_1 l_stringBuffer l_key)
                    (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_EQUAL_QUOTE))
                    (jm_append_1 l_stringBuffer (jm_getValue_1 this l_value))
                    (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CLOSE_QUOTE))
                    (if (< l_i (JR.i32 (- l_size2 1)))
                        (progn
                        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_AND))))))
                    (setf l_i (JR.i32 (+ l_i 1))))))
            (setf l_sqlStatement (jm_toString_0 l_stringBuffer))
            (jm_executeSQLStatement_1 this l_sqlStatement)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_SUCCESS_SQL_STATEMENT)) l_sqlStatement) this (JR.lexicalField this 'f_METHOD_UPDATE_WHERE))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.i32 (+ (JR.lexicalField this 'f_FAILED_SQL_STATEMENT) l_stringBuffer)) this (JR.lexicalField this 'f_METHOD_UPDATE_WHERE) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_deleteWhere_2) (cl-defgeneric jm_deleteWhere_2 (this p1 p2)))
(cl-defmethod jm_deleteWhere_2 ((this AbSqlRow) l_key l_value)
  (let (l_stringBuffer l_sqlStatement)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_DELETE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_FROM))
        (jm_append_1 l_stringBuffer (jm_getTableName_0 this))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_WHERE))
        (jm_append_1 l_stringBuffer l_key)
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_EQUAL_QUOTE))
        (jm_append_1 l_stringBuffer l_value)
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CLOSE_QUOTE))
        (condition-case jcaught (progn
            (setf l_sqlStatement (jm_toString_0 l_stringBuffer))
            (jm_executeSQLStatement_1 this l_sqlStatement)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_SUCCESS_SQL_STATEMENT)) l_sqlStatement) this (JR.lexicalField this 'f_METHOD_DELETE_WHERE))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_FAILED_SQL_STATEMENT)) (jm_toString_0 l_stringBuffer)) this (JR.lexicalField this 'f_METHOD_DELETE_WHERE) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_deleteWhere_1) (cl-defgeneric jm_deleteWhere_1 (this p1)))
(cl-defmethod jm_deleteWhere_1 ((this AbSqlRow) l_keysAndValues)
  (let (l_stringBuffer l_set l_keyArray l_size l_key l_value l_i l_sqlStatement)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_DELETE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_FROM))
        (jm_append_1 l_stringBuffer (jm_getTableName_0 this))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_WHERE))
        (condition-case jcaught (progn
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
            (jm_executeSQLStatement_1 this l_sqlStatement)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_SUCCESS_SQL_STATEMENT)) l_sqlStatement) this (JR.lexicalField this 'f_METHOD_DELETE_WHERE))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_FAILED_SQL_STATEMENT)) (jm_toString_0 l_stringBuffer)) this (JR.lexicalField this 'f_METHOD_DELETE_WHERE) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this AbSqlRow) l_values)
  (let (l_stringBuffer l_value l_i l_sqlStatement)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_INSERT_INTO))
        (jm_append_1 l_stringBuffer (jm_getTableName_0 this))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_VALUES))
        (condition-case jcaught (progn
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i (JR.i32 (- (jm_size_0 l_values) 1)))
                    (cl-block jcontinue
                (setf l_value (jm_getValue_1 this (jm_get_1 l_values l_i)))
                (setf l_value (jm_all_1 (Replace.jnew_2 (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_ESCAPE) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_DOUBLE_ESCAPE)) l_value))
                (jm_append_1 l_stringBuffer l_value)
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SINGLE_QUOTE_COMMA_SEP)))
                    (setf l_i (JR.i32 (+ l_i 1))))))
            (setf l_value (jm_getValue_1 this (jm_get_1 l_values (JR.i32 (- (jm_size_0 l_values) 1)))))
            (setf l_value (jm_all_1 (Replace.jnew_2 (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_ESCAPE) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_DOUBLE_ESCAPE)) l_value))
            (jm_append_1 l_stringBuffer l_value)
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_INSERT_END))
            (setf l_sqlStatement (jm_toString_0 l_stringBuffer))
            (jm_executeSQLStatement_1 this l_sqlStatement)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_SUCCESS_SQL_STATEMENT)) l_sqlStatement) this (JR.lexicalField this 'f_INSERT))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_FAILED_SQL_STATEMENT)) (jm_toString_0 l_stringBuffer)) this (JR.lexicalField this 'f_INSERT) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getRow_1) (cl-defgeneric jm_getRow_1 (this p1)))
(cl-defmethod jm_getRow_1 ((this AbSqlRow) l_keysAndValues)
  (let (l_stringBuffer l_result l_set l_keyArray l_size l_key l_value l_index l_sqlStatement l_rset l_resultSetMetaData l_columnCount l_columnName l_field)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SELECT_ALL_FROM))
        (jm_append_1 l_stringBuffer (jm_getTableName_0 this))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_WHERE))
        (condition-case jcaught (progn
            (setf l_result nil)
            (setf l_set (jm_keySet_0 l_keysAndValues))
            (setf l_keyArray (jm_toArray_0 l_set))
            (setf l_size (length l_keyArray))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_key (aref l_keyArray l_index))
                (setf l_value (JR.newString (jm_get_1 l_keysAndValues l_key)))
                (jm_append_1 l_stringBuffer l_key)
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_EQUAL_QUOTE))
                (jm_append_1 l_stringBuffer (jm_getValue_1 this l_value))
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CLOSE_QUOTE))
                (if (< l_index (JR.i32 (- l_size 1)))
                    (progn
                    (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_AND)))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (setf l_sqlStatement (jm_toString_0 l_stringBuffer))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SQL_STATEMENT_LABEL) l_sqlStatement) this (JR.lexicalField this 'f_METHOD_GET_ROW))))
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
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_ROW_VALUE_LABEL) (jm_toString_0 l_result)) this (JR.lexicalField this 'f_METHOD_GET_ROW))))
                (cl-return-from jreturn l_result))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_NO_RESULTS_IN_RESULT_SET) this (JR.lexicalField this 'f_METHOD_GET_ROW))))
            (cl-return-from jreturn nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.i32 (+ (JR.lexicalField this 'f_FAILED_SQL_STATEMENT) l_stringBuffer)) this (JR.lexicalField this 'f_METHOD_GET_ROW) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getRows_1) (cl-defgeneric jm_getRows_1 (this p1)))
(cl-defmethod jm_getRows_1 ((this AbSqlRow) l_keysAndValues)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getRows_2 this l_keysAndValues (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))))

    
(unless (fboundp 'jm_getRows_2) (cl-defgeneric jm_getRows_2 (this p1 p2)))
(cl-defmethod jm_getRows_2 ((this AbSqlRow) l_keysAndValues l_more)
  (let (l_stringBuffer l_rows l_set l_keyArray l_size l_key l_value l_index l_sqlStatement l_rset l_resultSetMetaData l_result l_columnCount l_columnName l_field l_resultAsString)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SELECT_ALL_FROM))
        (jm_append_1 l_stringBuffer (jm_getTableName_0 this))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_WHERE))
        (condition-case jcaught (progn
            (setf l_rows (BasicArrayListD.jnew_0))
            (setf l_set (jm_keySet_0 l_keysAndValues))
            (setf l_keyArray (jm_toArray_0 l_set))
            (setf l_size (length l_keyArray))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_key (aref l_keyArray l_index))
                (setf l_value (JR.newString (jm_get_1 l_keysAndValues l_key)))
                (jm_append_1 l_stringBuffer l_key)
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_EQUAL_QUOTE))
                (jm_append_1 l_stringBuffer (jm_getValue_1 this l_value))
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CLOSE_QUOTE))
                (if (< l_index (JR.i32 (- l_size 1)))
                    (progn
                    (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_AND)))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SQL_STATEMENT_LABEL) (JR.str l_stringBuffer)) this (JR.lexicalField this 'f_METHOD_GET_ROWS))))
            (jm_append_1 l_stringBuffer l_more)
            (setf l_sqlStatement (jm_toString_0 l_stringBuffer))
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
                (setf l_resultAsString (jm_toString_0 l_result))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_GET_ROW) l_resultAsString) this (JR.lexicalField this 'f_METHOD_GET_ROWS))))
                (jm_add_1 l_rows l_result))))
            (cl-return-from jreturn l_rows)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.i32 (+ (JR.lexicalField this 'f_FAILED_SQL_STATEMENT) l_stringBuffer)) this (JR.lexicalField this 'f_METHOD_GET_ROWS) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getAllRows_0) (cl-defgeneric jm_getAllRows_0 (this)))
(cl-defmethod jm_getAllRows_0 ((this AbSqlRow))
  (let (l_stringBuffer l_rows l_sqlStatement l_rset l_resultSetMetaData l_result l_columnCount l_columnName l_field l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SELECT_ALL_FROM))
        (jm_append_1 l_stringBuffer (jm_getTableName_0 this))
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SQL_STATEMENT_LABEL) (JR.str l_stringBuffer)) this (JR.lexicalField this 'f_METHOD_GET_ALL_ROWS))))
            (setf l_rows (BasicArrayListD.jnew_0))
            (setf l_sqlStatement (jm_toString_0 l_stringBuffer))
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
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_ROW_VALUES_LABEL) (jm_toString_0 l_result)) this (JR.lexicalField this 'f_METHOD_GET_ALL_ROWS))))
                (jm_add_1 l_rows l_result))))
            (cl-return-from jreturn l_rows)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.i32 (+ (JR.lexicalField this 'f_FAILED_SQL_STATEMENT) l_stringBuffer)) this (JR.lexicalField this 'f_METHOD_GET_ALL_ROWS) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getRowsWhereBetween_4) (cl-defgeneric jm_getRowsWhereBetween_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getRowsWhereBetween_4 ((this AbSqlRow) l_whereKeyValuePairs l_betweenColumn l_smallest l_largest)
  (let (l_stringBuffer l_rows l_set l_key l_value l_keyArray l_size l_index l_sqlStatement l_rset l_resultSetMetaData l_result l_columnNames l_columnCount l_columnName l_field)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SELECT_ALL_FROM))
        (jm_append_1 l_stringBuffer (jm_getTableName_0 this))
        (condition-case jcaught (progn
            (setf l_rows (BasicArrayListD.jnew_0))
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_WHERE))
            (setf l_set (jm_keySet_0 l_whereKeyValuePairs))
            (setf l_key nil)
            (setf l_value nil)
            (setf l_keyArray (jm_toArray_0 l_set))
            (setf l_size (length l_keyArray))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_key (aref l_keyArray l_index))
                (setf l_value (jm_get_1 l_whereKeyValuePairs l_key))
                (jm_append_1 l_stringBuffer l_key)
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_EQUAL_QUOTE))
                (jm_append_1 l_stringBuffer (jm_getValue_1 this l_value))
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CLOSE_QUOTE))
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_AND)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_append_1 l_stringBuffer l_betweenColumn)
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_MORE_THAN_QUOTE))
            (jm_append_1 l_stringBuffer l_smallest)
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CLOSE_QUOTE))
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_AND))
            (jm_append_1 l_stringBuffer l_betweenColumn)
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_LESS_THAN_QUOTE))
            (jm_append_1 l_stringBuffer l_largest)
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CLOSE_QUOTE))
            (setf l_sqlStatement (jm_toString_0 l_stringBuffer))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SQL_STATEMENT_LABEL) l_sqlStatement) this (JR.lexicalField this 'f_METHOD_GET_ROWS_WHERE_BETWEEN))))
            (setf l_rset (jm_executeSQLStatement_1 this l_sqlStatement))
            (setf l_resultSetMetaData (jm_getMetaData_0 l_rset))
            (setf l_result nil)
            (setf l_columnNames nil)
            (setf l_columnCount 0)
            (setf l_columnName nil)
            (setf l_field nil)
            (cl-block jbreak (while (jm_next_0 l_rset)
                    (cl-block jcontinue
                (setf l_result (jm_createHashMap_0 (JR.lexicalField this 'f_stdUtil)))
                (setf l_columnNames (BasicArrayListD.jnew_0))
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
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_ROW_VALUE_LABEL) (jm_toString_0 l_result)) this (JR.lexicalField this 'f_METHOD_GET_ROWS_WHERE_BETWEEN))))
                (jm_add_1 l_rows l_result))))
            (cl-return-from jreturn l_rows)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.i32 (+ (JR.lexicalField this 'f_FAILED_SQL_STATEMENT) l_stringBuffer)) this (JR.lexicalField this 'f_METHOD_GET_ROWS_WHERE_BETWEEN) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getRowsWhereBetween_3) (cl-defgeneric jm_getRowsWhereBetween_3 (this p1 p2 p3)))
(cl-defmethod jm_getRowsWhereBetween_3 ((this AbSqlRow) l_betweenColumn l_smallest l_largest)
  (let (l_stringBuffer l_rows l_sqlStatement l_rset l_resultSetMetaData l_columnName l_field l_result l_columnNames l_columnCount l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SELECT_ALL_FROM))
        (jm_append_1 l_stringBuffer (jm_getTableName_0 this))
        (condition-case jcaught (progn
            (setf l_rows (BasicArrayListD.jnew_0))
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_WHERE))
            (jm_append_1 l_stringBuffer l_betweenColumn)
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_MORE_THAN_QUOTE))
            (jm_append_1 l_stringBuffer l_smallest)
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CLOSE_QUOTE))
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_AND))
            (jm_append_1 l_stringBuffer l_betweenColumn)
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_LESS_THAN_QUOTE))
            (jm_append_1 l_stringBuffer l_largest)
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CLOSE_QUOTE))
            (setf l_sqlStatement (jm_toString_0 l_stringBuffer))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SQL_STATEMENT_LABEL) l_sqlStatement) this (JR.lexicalField this 'f_METHOD_GET_ROWS_WHERE_BETWEEN))))
            (setf l_rset (jm_executeSQLStatement_1 this l_sqlStatement))
            (setf l_resultSetMetaData (jm_getMetaData_0 l_rset))
            (setf l_columnName nil)
            (setf l_field nil)
            (setf l_result nil)
            (setf l_columnNames nil)
            (setf l_columnCount 0)
            (cl-block jbreak (while (jm_next_0 l_rset)
                    (cl-block jcontinue
                (setf l_result (jm_createHashMap_0 (JR.lexicalField this 'f_stdUtil)))
                (setf l_columnNames (BasicArrayListD.jnew_0))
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
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_ROW_VALUE_LABEL) (jm_toString_0 l_result)) this (JR.lexicalField this 'f_METHOD_GET_ROWS_WHERE_BETWEEN))))
                (jm_add_1 l_rows l_result))))
            (cl-return-from jreturn l_rows)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.i32 (+ (JR.lexicalField this 'f_FAILED_SQL_STATEMENT) l_stringBuffer)) this (JR.lexicalField this 'f_METHOD_GET_ROWS_WHERE_BETWEEN) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "AbSqlRow" "AbSqlColumn")


(JR.classPackage "AbSqlRow" "org.allbinary.logic.communication.sql")

