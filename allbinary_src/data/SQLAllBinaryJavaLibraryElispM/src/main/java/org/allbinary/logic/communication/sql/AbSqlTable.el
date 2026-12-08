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

(defclass AbSqlTable (AbSqlBasic)
  ((f_logUtil :initform nil)
   (f_tableName :initform nil)
   (f_METHOD_CREATED_TABLE :initform nil)
   (f_METHOD_DROP_TABLE :initform nil)
   (f_TABLE_CREATION_SUCCESS :initform nil)
   (f_DROPPED_SUCCESS :initform nil)))

    
(defun AbSqlTable.jnew_1 (l_databaseConnectionInfoInterface)
  (let ((this (make-instance 'AbSqlTable)))
    (AbSqlTable.jinit_1 this l_databaseConnectionInfoInterface)
    this))

(defun AbSqlTable.jinit_1 (this l_databaseConnectionInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBasic" 1 this l_databaseConnectionInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_METHOD_CREATED_TABLE) "createTable()")
    (setf (slot-value this 'f_METHOD_DROP_TABLE) "dropTable()")
    (setf (slot-value this 'f_TABLE_CREATION_SUCCESS) "Table Creation Successful: ")
    (setf (slot-value this 'f_DROPPED_SUCCESS) " Dropped Successfully") nil)))
  this)

    
(unless (fboundp 'jm_setTableName_1) (cl-defgeneric jm_setTableName_1 (this p1)))
(cl-defmethod jm_setTableName_1 ((this AbSqlTable) l_tableName)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_tableName) l_tableName))))

    
(unless (fboundp 'jm_getTableName_0) (cl-defgeneric jm_getTableName_0 (this)))
(cl-defmethod jm_getTableName_0 ((this AbSqlTable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_tableName)))))

    
(unless (fboundp 'jm_createTable_1) (cl-defgeneric jm_createTable_1 (this p1)))
(cl-defmethod jm_createTable_1 ((this AbSqlTable) l_data)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_executeSQLStatement_1 this l_data)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat (JR.lexicalField this 'f_TABLE_CREATION_SUCCESS) (JR.lexicalField this 'f_tableName)) " with statement: ") l_data) this (JR.lexicalField this 'f_METHOD_CREATED_TABLE))))
            (cl-return-from jreturn (JR.concat (JR.lexicalField this 'f_tableName) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CREATE_RETURN)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "Table Creation Failed: " (JR.lexicalField this 'f_tableName)) " with statement: ") l_data) this (JR.lexicalField this 'f_METHOD_CREATED_TABLE) l_e)))
            (cl-return-from jreturn (JR.concat (JR.concat "Failed to Create " (JR.lexicalField this 'f_tableName)) " table.")))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_dropTable_0) (cl-defgeneric jm_dropTable_0 (this)))
(cl-defmethod jm_dropTable_0 ((this AbSqlTable))
  (let (l_sqlStatement)
    (cl-block jreturn
        (setf l_sqlStatement (JR.concat (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_DROP_TABLE) (JR.lexicalField this 'f_tableName)))
        (condition-case jcaught (progn
            (jm_executeSQLStatement_1 this l_sqlStatement)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_SUCCESS_SQL_STATEMENT)) l_sqlStatement) this (JR.lexicalField this 'f_METHOD_DROP_TABLE))))
            (cl-return-from jreturn (JR.concat (JR.lexicalField this 'f_tableName) (JR.lexicalField this 'f_DROPPED_SUCCESS)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_FAILED_SQL_STATEMENT)) l_sqlStatement) this (JR.lexicalField this 'f_METHOD_DROP_TABLE) l_e)))
            (cl-return-from jreturn (JR.concat (JR.concat "Failed to Drop " (JR.lexicalField this 'f_tableName)) " table.")))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "AbSqlTable" "AbSqlBasic")


(JR.classPackage "AbSqlTable" "org.allbinary.logic.communication.sql")

