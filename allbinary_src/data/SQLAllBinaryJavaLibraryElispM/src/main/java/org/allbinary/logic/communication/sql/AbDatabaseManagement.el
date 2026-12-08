;;; -*- lexical-binding: t; -*-
;;;; 
;;;; To change this license header, choose License Headers in Project Properties. 
;;;; To change this template file, choose Tools | Templates 
;;;; and open the template in the editor.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.communication.sql

(defclass AbDatabaseManagement (AbSqlBean)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_sqlCommandLog :initform nil)
   (f_GRANT_ALL :initform nil)
   (f_DOT_STAR :initform nil)
   (f_TO :initform nil)
   (f_AT_LOCALHOST :initform nil)
   (f_IDENTIFIED_BY :initform nil)
   (f_WITH_GRANT_OPTION :initform nil)
   (f_FAILED :initform nil)
   (f_GET_HOST_NAME :initform nil)
   (f_METHOD_ADD_USER :initform nil)
   (f_METHOD_ADD_USERS :initform nil)
   (f_METHOD_ADD_DB :initform nil)
   (f_METHOD_ADD_DATABASES :initform nil)
   (f_METHOD_ADD_TABLES :initform nil)
   (f_UNABLE_TO_CREATE_USER :initform nil)
   (f_UNABLE_TO_CREATE_DATABASE :initform nil)
   (f_UNABLE_TO_CREATE_TABLES :initform nil)
   (f_ADD_TABLES_RESULTS_LABEL :initform nil)))

    
(defun AbDatabaseManagement.jnew_1 (l_databaseConnectionInfoInterface)
  (let ((this (make-instance 'AbDatabaseManagement)))
    (AbDatabaseManagement.jinit_1 this l_databaseConnectionInfoInterface)
    this))

(defun AbDatabaseManagement.jinit_1 (this l_databaseConnectionInfoInterface)
  (JR.overload (list
    (list (function AbDatabaseManagement.jinit_1__1) (list "?" "L:DatabaseConnectionInfoInterface"))
    (list (function AbDatabaseManagement.jinit_1__2) (list "?" "L:DbConnectionInfo"))) this l_databaseConnectionInfoInterface))

(defun AbDatabaseManagement.jinit_1__1 (this l_databaseConnectionInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBean" 1 this l_databaseConnectionInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_sqlCommandLog) (StringMaker.jnew_0))
    (setf (slot-value this 'f_GRANT_ALL) "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON ")
    (setf (slot-value this 'f_DOT_STAR) ".*")
    (setf (slot-value this 'f_TO) " TO ")
    (setf (slot-value this 'f_AT_LOCALHOST) "@localhost")
    (setf (slot-value this 'f_IDENTIFIED_BY) " IDENTIFIED BY '")
    (setf (slot-value this 'f_WITH_GRANT_OPTION) "' WITH GRANT OPTION")
    (setf (slot-value this 'f_FAILED) "Failed")
    (setf (slot-value this 'f_GET_HOST_NAME) "getHostName()")
    (setf (slot-value this 'f_METHOD_ADD_USER) "addUser()")
    (setf (slot-value this 'f_METHOD_ADD_USERS) "addUsers()")
    (setf (slot-value this 'f_METHOD_ADD_DB) "addDb()")
    (setf (slot-value this 'f_METHOD_ADD_DATABASES) "addDatabases()")
    (setf (slot-value this 'f_METHOD_ADD_TABLES) "addTables()")
    (setf (slot-value this 'f_UNABLE_TO_CREATE_USER) "Unable to Create User: ")
    (setf (slot-value this 'f_UNABLE_TO_CREATE_DATABASE) "Unable to Create Database: ")
    (setf (slot-value this 'f_UNABLE_TO_CREATE_TABLES) "Unable to Create Tables")
    (setf (slot-value this 'f_ADD_TABLES_RESULTS_LABEL) "Add Table Results: ") nil)))
  this)

    
(defun AbDatabaseManagement.jinit_1__2 (this l_connectionInfo)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBean" 1 this l_connectionInfo)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_sqlCommandLog) (StringMaker.jnew_0))
    (setf (slot-value this 'f_GRANT_ALL) "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON ")
    (setf (slot-value this 'f_DOT_STAR) ".*")
    (setf (slot-value this 'f_TO) " TO ")
    (setf (slot-value this 'f_AT_LOCALHOST) "@localhost")
    (setf (slot-value this 'f_IDENTIFIED_BY) " IDENTIFIED BY '")
    (setf (slot-value this 'f_WITH_GRANT_OPTION) "' WITH GRANT OPTION")
    (setf (slot-value this 'f_FAILED) "Failed")
    (setf (slot-value this 'f_GET_HOST_NAME) "getHostName()")
    (setf (slot-value this 'f_METHOD_ADD_USER) "addUser()")
    (setf (slot-value this 'f_METHOD_ADD_USERS) "addUsers()")
    (setf (slot-value this 'f_METHOD_ADD_DB) "addDb()")
    (setf (slot-value this 'f_METHOD_ADD_DATABASES) "addDatabases()")
    (setf (slot-value this 'f_METHOD_ADD_TABLES) "addTables()")
    (setf (slot-value this 'f_UNABLE_TO_CREATE_USER) "Unable to Create User: ")
    (setf (slot-value this 'f_UNABLE_TO_CREATE_DATABASE) "Unable to Create Database: ")
    (setf (slot-value this 'f_UNABLE_TO_CREATE_TABLES) "Unable to Create Tables")
    (setf (slot-value this 'f_ADD_TABLES_RESULTS_LABEL) "Add Table Results: ") nil)))
  this)

    
(unless (fboundp 'jm_getHostName_0) (cl-defgeneric jm_getHostName_0 (this)))
(cl-defmethod jm_getHostName_0 ((this AbDatabaseManagement))
  (let (l_addr)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_addr (InetAddress.jm_getLocalHost_0))
            (cl-return-from jreturn (jm_getHostName_0 l_addr))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_FAILED) this (JR.lexicalField this 'f_GET_HOST_NAME) l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addDbUser_4) (cl-defgeneric jm_addDbUser_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_addDbUser_4 ((this AbDatabaseManagement) l_hostName l_db l_userName l_password)
  (let (l_stringBuffer l_sqlStatement)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_GRANT_ALL))
        (jm_append_1 l_stringBuffer l_db)
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_DOT_STAR))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_TO))
        (jm_append_1 l_stringBuffer l_userName)
        (jm_append_1 l_stringBuffer l_hostName)
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_IDENTIFIED_BY))
        (jm_append_1 l_stringBuffer l_password)
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_WITH_GRANT_OPTION))
        (setf l_sqlStatement (jm_toString_0 l_stringBuffer))
        (jm_append_1 (JR.lexicalField this 'f_sqlCommandLog) l_sqlStatement)
        (jm_append_1 (JR.lexicalField this 'f_sqlCommandLog) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_NEW_LINE))
        (JR.superCall (quote AbSqlBean) (function jm_executeSQLStatement_1) this l_sqlStatement)
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_addDbUser_3) (cl-defgeneric jm_addDbUser_3 (this p1 p2 p3)))
(cl-defmethod jm_addDbUser_3 ((this AbDatabaseManagement) l_db l_userName l_password)
  (let (l_hostName)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_addDbUser_4 this (JR.lexicalField this 'f_AT_LOCALHOST) l_db l_userName l_password)
            (setf l_hostName (jm_getHostName_0 this))
            (if (not (null l_hostName))
                (progn
                (jm_addDbUser_4 this l_hostName l_db l_userName l_password)))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_UNABLE_TO_CREATE_USER) l_userName) this (JR.lexicalField this 'f_METHOD_ADD_USER) l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addDb_1) (cl-defgeneric jm_addDb_1 (this p1)))
(cl-defmethod jm_addDb_1 ((this AbDatabaseManagement) l_db)
  (let (l_sqlStatement)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_sqlStatement (JR.concat (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CREATE_DATABASE) l_db))
            (jm_append_1 (JR.lexicalField this 'f_sqlCommandLog) l_sqlStatement)
            (jm_append_1 (JR.lexicalField this 'f_sqlCommandLog) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_NEW_LINE))
            (JR.superCall (quote AbSqlBean) (function jm_executeSQLStatement_1) this l_sqlStatement)
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_UNABLE_TO_CREATE_DATABASE) l_db) this (JR.lexicalField this 'f_METHOD_ADD_DB) l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "AbDatabaseManagement" "AbSqlBean")


(JR.classPackage "AbDatabaseManagement" "org.allbinary.logic.communication.sql")

