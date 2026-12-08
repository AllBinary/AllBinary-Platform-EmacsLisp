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

(defclass AbSqlColumn (AbSqlTable)
  ((f_logUtil :initform nil)
   (f_LARGEST_INT_VALUE_IN_COLUMN :initform nil)
   (f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN :initform nil)
   (f_METHOD_GET_COLUMN :initform nil)
   (f_METHOD_GET_COLUMN_WHERE :initform nil)
   (f_INVALID_RESULT :initform nil)))

    
(defun AbSqlColumn.jnew_1 (l_databaseConnectionInfoInterface)
  (let ((this (make-instance 'AbSqlColumn)))
    (AbSqlColumn.jinit_1 this l_databaseConnectionInfoInterface)
    this))

(defun AbSqlColumn.jinit_1 (this l_databaseConnectionInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlTable" 1 this l_databaseConnectionInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_LARGEST_INT_VALUE_IN_COLUMN) (JR.unescape "\\nLargest Int Value in column: "))
    (setf (slot-value this 'f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN) "getLargestIntegerInColumn")
    (setf (slot-value this 'f_METHOD_GET_COLUMN) "getColumn")
    (setf (slot-value this 'f_METHOD_GET_COLUMN_WHERE) "getColumnWhere")
    (setf (slot-value this 'f_INVALID_RESULT) "-1") nil)))
  this)

    
(unless (fboundp 'jm_getLargestIntegerInColumnWhere_3) (cl-defgeneric jm_getLargestIntegerInColumnWhere_3 (this p1 p2 p3)))
(cl-defmethod jm_getLargestIntegerInColumnWhere_3 ((this AbSqlColumn) l_columnName l_key l_value)
  (let (l_stringBuffer l_sqlStatement l_largest l_rset l_intValue l_largestAsString)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SELECT))
        (jm_append_1 l_stringBuffer l_columnName)
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_FROM))
        (jm_append_1 l_stringBuffer (jm_getTableName_0 this))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_WHERE))
        (jm_append_1 l_stringBuffer l_key)
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_EQUAL_QUOTE))
        (jm_append_1 l_stringBuffer l_value)
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CLOSE_QUOTE))
        (setf l_sqlStatement (jm_toString_0 l_stringBuffer))
        (condition-case jcaught (progn
            (setf l_largest 0)
            (setf l_rset (jm_executeSQLStatement_1 this l_sqlStatement))
            (cl-block jbreak (while (jm_next_0 l_rset)
                    (cl-block jcontinue
                (setf l_intValue (jm_getInt_1 l_rset l_columnName))
                (if (> l_intValue l_largest)
                    (progn
                    (setf l_largest l_intValue))))))
            (setf l_largestAsString (jm_toString_0 l_largest))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SQL_STATEMENT_LABEL))
                (jm_append_1 l_stringBuffer l_sqlStatement)
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_LARGEST_INT_VALUE_IN_COLUMN))
                (jm_append_1 l_stringBuffer l_largestAsString)
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (JR.lexicalField this 'f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN))))
            (cl-return-from jreturn l_largestAsString)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_FAILED_SQL_STATEMENT)) l_sqlStatement) this (JR.lexicalField this 'f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN) l_e)))
            (cl-return-from jreturn (JR.lexicalField this 'f_INVALID_RESULT)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getColumn_1) (cl-defgeneric jm_getColumn_1 (this p1)))
(cl-defmethod jm_getColumn_1 ((this AbSqlColumn) l_columnName)
  (let (l_column l_stringBuffer l_sqlStatement l_rset l_field)
    (cl-block jreturn
        (setf l_column (BasicArrayListD.jnew_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SELECT))
        (jm_append_1 l_stringBuffer l_columnName)
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_FROM))
        (jm_append_1 l_stringBuffer (jm_getTableName_0 this))
        (setf l_sqlStatement (jm_toString_0 l_stringBuffer))
        (condition-case jcaught (progn
            (setf l_rset (jm_executeSQLStatement_1 this l_sqlStatement))
            (cl-block jbreak (while (jm_next_0 l_rset)
                    (cl-block jcontinue
                (setf l_field (JR.toString (jm_getObject_1 l_rset l_columnName)))
                (jm_add_1 l_column l_field))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SQL_STATEMENT_LABEL))
                (jm_append_1 l_stringBuffer l_sqlStatement)
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_COLUMN_VALUE))
                (jm_append_1 l_stringBuffer (jm_toString_0 l_column))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (JR.lexicalField this 'f_METHOD_GET_COLUMN))))
            (cl-return-from jreturn l_column)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_FAILED_SQL_STATEMENT)) l_sqlStatement) this (JR.lexicalField this 'f_METHOD_GET_COLUMN) l_e)))
            (cl-return-from jreturn l_column))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getColumnWhere_3) (cl-defgeneric jm_getColumnWhere_3 (this p1 p2 p3)))
(cl-defmethod jm_getColumnWhere_3 ((this AbSqlColumn) l_columnName l_key l_value)
  (let (l_stringBuffer l_sqlStatement l_column l_rset l_field)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SELECT))
        (jm_append_1 l_stringBuffer l_columnName)
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_FROM))
        (jm_append_1 l_stringBuffer (jm_getTableName_0 this))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_WHERE))
        (jm_append_1 l_stringBuffer l_key)
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_EQUAL_QUOTE))
        (jm_append_1 l_stringBuffer l_value)
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CLOSE_QUOTE))
        (setf l_sqlStatement (jm_toString_0 l_stringBuffer))
        (setf l_column (BasicArrayListD.jnew_0))
        (setf l_rset nil)
        (setf l_field nil)
        (condition-case jcaught (progn
            (setf l_rset (jm_executeSQLStatement_1 this l_sqlStatement))
            (cl-block jbreak (while (jm_next_0 l_rset)
                    (cl-block jcontinue
                (setf l_field (JR.toString (jm_getObject_1 l_rset l_columnName)))
                (jm_add_1 l_column l_field))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SQL_STATEMENT_LABEL))
                (jm_append_1 l_stringBuffer l_sqlStatement)
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_COLUMN_VALUE))
                (jm_append_1 l_stringBuffer (jm_toString_0 l_column))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (JR.lexicalField this 'f_METHOD_GET_COLUMN_WHERE))))
            (cl-return-from jreturn l_column)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_FAILED_SQL_STATEMENT)) l_sqlStatement) this (JR.lexicalField this 'f_METHOD_GET_COLUMN_WHERE) l_e)))
            (cl-return-from jreturn l_column))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "AbSqlColumn" "AbSqlTable")


(JR.classPackage "AbSqlColumn" "org.allbinary.logic.communication.sql")

