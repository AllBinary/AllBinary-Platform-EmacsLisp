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
;;;; package org.allbinary.logic.communication.sql.connection.pool

(defclass SqlConnectionPool (JObject)
  ((f_logUtil :initform nil)
   (f_stdUtil :initform nil)
   (f_connectionHashMap :initform nil)
   (f_FIRST_NEW_CONNECTION_CREATED :initform nil)
   (f_FIRST :initform nil)
   (f_NEW_CONNECTION_FOR :initform nil)
   (f_CREATED :initform nil)
   (f_NUMBER_OF_SQL_CONNECTIONS_FOR :initform nil)
   (f_NUMBER_OF_SQL_CONNECTION_VECTORS :initform nil)
   (f_IS :initform nil)
   (f_CONNECTION_ALLREADY_CLOSED :initform nil)
   (f_METHOD_GET :initform nil)
   (f_METHOD_ADD :initform nil)))

(defvar SqlConnectionPool.jcell_instance :jnone)
(defun SqlConnectionPool.jstatic_instance ()
  (when (eq SqlConnectionPool.jcell_instance :jnone) (setq SqlConnectionPool.jcell_instance nil) (setq SqlConnectionPool.jcell_instance (SqlConnectionPool.jnew_0)))
  SqlConnectionPool.jcell_instance)
(defun SqlConnectionPool.jset_instance (value) (setq SqlConnectionPool.jcell_instance value))
(gv-define-simple-setter SqlConnectionPool.jstatic_instance SqlConnectionPool.jset_instance)

    
(defun SqlConnectionPool.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SqlConnectionPool.jstatic_instance)))))

    
(defun SqlConnectionPool.jnew_0 ()
  (let ((this (make-instance 'SqlConnectionPool)))
    (SqlConnectionPool.jinit_0 this)
    this))

(defun SqlConnectionPool.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_stdUtil) (StdUtil.jm_getInstance_0))
    (setf (slot-value this 'f_connectionHashMap) nil)
    (setf (slot-value this 'f_FIRST_NEW_CONNECTION_CREATED) "First New Connection Created: ")
    (setf (slot-value this 'f_FIRST) "First ")
    (setf (slot-value this 'f_NEW_CONNECTION_FOR) "New Connection For ")
    (setf (slot-value this 'f_CREATED) " Created")
    (setf (slot-value this 'f_NUMBER_OF_SQL_CONNECTIONS_FOR) "Number Of Sql Connections for: ")
    (setf (slot-value this 'f_NUMBER_OF_SQL_CONNECTION_VECTORS) "Number Of Sql Connection Vectors: ")
    (setf (slot-value this 'f_IS) " is ")
    (setf (slot-value this 'f_CONNECTION_ALLREADY_CLOSED) "Connection AllReady Closed")
    (setf (slot-value this 'f_METHOD_GET) "get()")
    (setf (slot-value this 'f_METHOD_ADD) "add()")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this SqlConnectionPool) l_url)
  (let (l_connectionVector l_stringBuffer l_size l_sqlConnection l_i)
    (cl-block jreturn
        (if (null (JR.lexicalField this 'f_connectionHashMap))
            (progn
            (setf (JR.lexicalField this 'f_connectionHashMap) (jm_createHashMap_0 (JR.lexicalField this 'f_stdUtil)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGPOOL))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_FIRST_NEW_CONNECTION_CREATED) l_url) this (JR.lexicalField this 'f_METHOD_GET))))
            (cl-return-from jreturn (DriverManager.jm_getConnection_1 l_url)))
            (progn
            (setf l_connectionVector (jm_get_1 (JR.lexicalField this 'f_connectionHashMap) l_url))
            (if (null l_connectionVector)
                (progn
                (setf l_connectionVector (BasicArrayListD.jnew_0))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGPOOL))
                    (progn
                    (setf l_stringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_FIRST))
                    (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_NEW_CONNECTION_FOR))
                    (jm_append_1 l_stringBuffer l_url)
                    (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_CREATED))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (JR.lexicalField this 'f_METHOD_GET))))
                (cl-return-from jreturn (DriverManager.jm_getConnection_1 l_url)))
                (if (= (jm_size_0 l_connectionVector) 0)
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGPOOL))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_NEW_CONNECTION_FOR)) l_url) (JR.lexicalField this 'f_CREATED))) this (JR.lexicalField this 'f_METHOD_GET))))
                (cl-return-from jreturn (DriverManager.jm_getConnection_1 l_url)))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (setf l_size (jm_size_0 l_connectionVector))
                (progn
                    (setf l_i 0)
                    (cl-block jbreak (while (< l_i l_size)
                        (cl-block jcontinue
                    (setf l_sqlConnection (jm_get_1 l_connectionVector l_i))
                    (if (not (jm_isClosed_0 l_sqlConnection))
                        (progn
                        (jm_remove_1 l_connectionVector l_sqlConnection)
                        (jm_put_2 (JR.lexicalField this 'f_connectionHashMap) l_url l_connectionVector)
                        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGPOOL))
                            (progn
                            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_NUMBER_OF_SQL_CONNECTIONS_FOR))
                            (jm_append_1 l_stringBuffer l_url)
                            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_IS))
                            (jm_appendint_1 l_stringBuffer (jm_size_0 l_connectionVector))
                            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_NUMBER_OF_SQL_CONNECTION_VECTORS) (JR.str (jm_size_0 (JR.lexicalField this 'f_connectionHashMap)))) this (JR.lexicalField this 'f_METHOD_GET))
                            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (JR.lexicalField this 'f_METHOD_GET))))
                        (cl-return-from jreturn l_sqlConnection))))
                        (setf l_i (JR.i32 (+ l_i 1)))))))))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGPOOL))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_NEW_CONNECTION_FOR))
            (jm_append_1 l_stringBuffer l_url)
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_CREATED))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (JR.lexicalField this 'f_METHOD_GET))))
        (cl-return-from jreturn (DriverManager.jm_getConnection_1 l_url)))))

    
(unless (fboundp 'jm_add_2) (cl-defgeneric jm_add_2 (this p1 p2)))
(cl-defmethod jm_add_2 ((this SqlConnectionPool) l_url l_sqlConnection)
  (let (l_connectionVector l_stringBuffer)
    (cl-block jreturn
        (if (not (jm_isClosed_0 l_sqlConnection))
            (progn
            (setf l_connectionVector nil)
            (if (null (JR.lexicalField this 'f_connectionHashMap))
                (progn
                (setf (JR.lexicalField this 'f_connectionHashMap) (jm_createHashMap_0 (JR.lexicalField this 'f_stdUtil)))
                (setf l_connectionVector (BasicArrayListD.jnew_0))
                (jm_add_1 l_connectionVector l_sqlConnection))
                (progn
                (setf l_connectionVector (jm_get_1 (JR.lexicalField this 'f_connectionHashMap) l_url))
                (if (null l_connectionVector)
                    (progn
                    (setf l_connectionVector (BasicArrayListD.jnew_0))))
                (jm_add_1 l_connectionVector l_sqlConnection)
                (jm_put_2 (JR.lexicalField this 'f_connectionHashMap) l_url l_connectionVector)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGPOOL))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_NUMBER_OF_SQL_CONNECTIONS_FOR))
                (jm_append_1 l_stringBuffer l_url)
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_IS))
                (jm_appendint_1 l_stringBuffer (jm_size_0 l_connectionVector))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_NUMBER_OF_SQL_CONNECTION_VECTORS) (JR.str (jm_size_0 (JR.lexicalField this 'f_connectionHashMap)))) this (JR.lexicalField this 'f_METHOD_ADD))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (JR.lexicalField this 'f_METHOD_ADD))))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGPOOL))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_CONNECTION_ALLREADY_CLOSED) this (JR.lexicalField this 'f_METHOD_ADD)))))))


(JR.classPackage "SqlConnectionPool" "org.allbinary.logic.communication.sql.connection.pool")

