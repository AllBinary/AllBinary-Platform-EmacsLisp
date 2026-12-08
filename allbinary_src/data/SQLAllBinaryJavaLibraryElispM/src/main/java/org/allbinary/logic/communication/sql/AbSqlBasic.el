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

(defclass AbSqlBasic (JObject)
  ((f_logUtil :initform nil)
   (f_sqlConnectionPool :initform nil)
   (f_databaseConnectionInfoInterface :initform nil)
   (f_connectAttemptCounter :initform 0)
   (f_conn :initform nil)
   (f_stringUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_commonSeps :initform nil)
   (f_stdUtil :initform nil)
   (f_sqlTypeStrings :initform nil)
   (f_sqlStrings :initform nil)
   (f_INSERT :initform nil)
   (f_UPDATE :initform nil)
   (f_FAILED_SQL_STATEMENT :initform nil)
   (f_SUCCESS_SQL_STATEMENT :initform nil)
   (f_METHOD_EXECUTED_SQL_STATEMENT :initform nil)
   (f_METHOD_CREATE :initform nil)
   (f_DATABASE_CREATED_LABEL :initform nil)
   (f_DATABASE_CREATION_FAILED_LABEL :initform nil)
   (f_SQL_CONNECTION_FAILED :initform nil)
   (f_SQL_CONNECTION_RETRYING :initform nil)
   (f_SQL_CONNECTION_RETRY :initform nil)
   (f_METHOD_CREATE_CONNECTION :initform nil)
   (f_METHOD_INITIALIZE :initform nil)
   (f_LOAD_JDBC_DRIVER_FAILED_LABEL :initform nil)))

    
(defun AbSqlBasic.jnew_1 (l_databaseConnectionInfoInterface)
  (let ((this (make-instance 'AbSqlBasic)))
    (AbSqlBasic.jinit_1 this l_databaseConnectionInfoInterface)
    this))

(defun AbSqlBasic.jinit_1 (this l_databaseConnectionInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_sqlConnectionPool) (SqlConnectionPool.jm_getInstance_0))
    
    
    
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_stdUtil) (StdUtil.jm_getInstance_0))
    (setf (slot-value this 'f_sqlTypeStrings) (SqlTypeStrings.jm_getInstance_0))
    (setf (slot-value this 'f_sqlStrings) (SqlStrings.jm_getInstance_0))
    (setf (slot-value this 'f_INSERT) "insert")
    (setf (slot-value this 'f_UPDATE) "update")
    (setf (slot-value this 'f_FAILED_SQL_STATEMENT) (JR.unescape "Failed\\nSQL Statement: "))
    (setf (slot-value this 'f_SUCCESS_SQL_STATEMENT) (JR.unescape "Success\\nSQL Statement: "))
    (setf (slot-value this 'f_METHOD_EXECUTED_SQL_STATEMENT) "executedSQLStatement")
    (setf (slot-value this 'f_METHOD_CREATE) "create")
    (setf (slot-value this 'f_DATABASE_CREATED_LABEL) "Database Created: ")
    (setf (slot-value this 'f_DATABASE_CREATION_FAILED_LABEL) "Database Creation Failed: ")
    (setf (slot-value this 'f_SQL_CONNECTION_FAILED) "SQL Connection Failed")
    (setf (slot-value this 'f_SQL_CONNECTION_RETRYING) "SQL Connection Retrying")
    (setf (slot-value this 'f_SQL_CONNECTION_RETRY) "SQL Connection Retry")
    (setf (slot-value this 'f_METHOD_CREATE_CONNECTION) "createConnection()")
    (setf (slot-value this 'f_METHOD_INITIALIZE) "initialize")
    (setf (slot-value this 'f_LOAD_JDBC_DRIVER_FAILED_LABEL) "Load JDBC Driver Failed: ")
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_databaseConnectionInfoInterface) l_databaseConnectionInfoInterface)
        (setf (JR.lexicalField this 'f_connectAttemptCounter) 0)
        (setf (JR.lexicalField this 'f_conn) nil)))
  this)

    
(unless (fboundp 'jm_executeSQLStatement_1) (cl-defgeneric jm_executeSQLStatement_1 (this p1)))
(cl-defmethod jm_executeSQLStatement_1 ((this AbSqlBasic) l_statement)
  (let (l_stmt l_rset l_tempConnection)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_initialize_0 this)
            (setf l_stmt (jm_createStatement_0 (JR.lexicalField this 'f_conn)))
            (jm_execute_1 l_stmt l_statement)
            (setf l_rset (jm_getResultSet_0 l_stmt))
            (jm_close_0 l_stmt)
            (setf l_tempConnection (JR.lexicalField this 'f_conn))
            (setf (JR.lexicalField this 'f_conn) nil)
            (jm_add_2 (JR.lexicalField this 'f_sqlConnectionPool) (jm_getUrl_0 (jm_getDatabaseConnectionInfoInterface_0 this)) l_tempConnection)
            (cl-return-from jreturn l_rset)) (error (cond
 ((JR.catchMatches jcaught (quote (SQLException ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_FAILED_SQL_STATEMENT) l_statement) this (JR.lexicalField this 'f_METHOD_EXECUTED_SQL_STATEMENT) l_e)))
            (jm_close_0 (JR.lexicalField this 'f_conn))
            (setf (JR.lexicalField this 'f_conn) nil)
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_create_1) (cl-defgeneric jm_create_1 (this p1)))
(cl-defmethod jm_create_1 ((this AbSqlBasic) l_databaseName)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_executeSQLStatement_1 this (JR.concat (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CREATE_DATABASE) l_databaseName))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_DATABASE_CREATED_LABEL) l_databaseName) this (JR.lexicalField this 'f_METHOD_CREATE))))
            (cl-return-from jreturn (JR.concat l_databaseName (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CREATE_RETURN)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_DATABASE_CREATION_FAILED_LABEL) l_databaseName) this (JR.lexicalField this 'f_METHOD_CREATE) l_e)))
            (cl-return-from jreturn (JR.concat (JR.lexicalField this 'f_DATABASE_CREATION_FAILED_LABEL) l_databaseName)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_createConnection_0) (cl-defgeneric jm_createConnection_0 (this)))
(cl-defmethod jm_createConnection_0 ((this AbSqlBasic))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (JR.lexicalField this 'f_conn) (jm_get_1 (JR.lexicalField this 'f_sqlConnectionPool) (jm_getUrl_0 (jm_getDatabaseConnectionInfoInterface_0 this))))) (error (cond
 ((JR.catchMatches jcaught (quote (SQLException ))) (let ((l_se (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_SQL_CONNECTION_RETRYING) this (JR.lexicalField this 'f_METHOD_CREATE_CONNECTION) l_se)))
            (condition-case jcaught (progn
                (jm_sleep_1 (Thread.jm_currentThread_0) 2000)
                (if (< (JR.lexicalField this 'f_connectAttemptCounter) 10)
                    (progn
                    (setf (JR.lexicalField this 'f_connectAttemptCounter) (JR.i32 (+ (JR.lexicalField this 'f_connectAttemptCounter) 1)))
                    (jm_initialize_0 this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                    (progn
                    (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_SQL_CONNECTION_RETRY) (jm_getMessage_0 l_se)) this (JR.lexicalField this 'f_METHOD_CREATE_CONNECTION) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_initialize_0) (cl-defgeneric jm_initialize_0 (this)))
(cl-defmethod jm_initialize_0 ((this AbSqlBasic))
  (let (l_loader l_jdbcDriverClass)
    (cl-block jreturn
        (condition-case jcaught (progn
            (progn
                (condition-case jcaught (progn
                    (setf l_loader (jm_getContextClassLoader_0 (Thread.jm_currentThread_0)))
                    (setf l_jdbcDriverClass (jm_loadClass_1 l_loader (jm_getJdbcDriver_0 (jm_getDatabaseConnectionInfoInterface_0 this))))
                    (jm_newInstance_0 l_jdbcDriverClass)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                        (progn
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_LOAD_JDBC_DRIVER_FAILED_LABEL) (jm_getJdbcDriver_0 (jm_getDatabaseConnectionInfoInterface_0 this))) this (JR.lexicalField this 'f_METHOD_INITIALIZE) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))
            (jm_createConnection_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_se (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_SQL_CONNECTION_FAILED) this (JR.lexicalField this 'f_METHOD_INITIALIZE) l_se))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getDatabaseConnectionInfoInterface_0) (cl-defgeneric jm_getDatabaseConnectionInfoInterface_0 (this)))
(cl-defmethod jm_getDatabaseConnectionInfoInterface_0 ((this AbSqlBasic))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_databaseConnectionInfoInterface)))))

    
(unless (fboundp 'jm_setDatabaseConnectionInfoInterface_1) (cl-defgeneric jm_setDatabaseConnectionInfoInterface_1 (this p1)))
(cl-defmethod jm_setDatabaseConnectionInfoInterface_1 ((this AbSqlBasic) l_databaseConnectionInfoInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_databaseConnectionInfoInterface) l_databaseConnectionInfoInterface))))


(JR.classPackage "AbSqlBasic" "org.allbinary.logic.communication.sql")

