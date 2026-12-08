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
;;;; package org.allbinary.business.init.db

(defclass DbConnectionInfo (JObject)
  ((f_jdbcDriver :initform nil)
   (f_name :initform nil)
   (f_userName :initform nil)
   (f_password :initform nil)
   (f_schema :initform nil)
   (f_server :initform nil)
   (f_port :initform nil)
   (f_url :initform nil)
   (f_host :initform nil)
   (f_SCHEMA_SEP :initform nil)
   (f_USER_NAME_KEY :initform nil)
   (f_PASSWORD_KEY :initform nil)))

(JR.registerInterfaces (quote DbConnectionInfo) (quote (DatabaseConnectionInfoInterface )))

    
(defun DbConnectionInfo.jnew_0 ()
  (let ((this (make-instance 'DbConnectionInfo)))
    (DbConnectionInfo.jinit_0 this)
    this))

(defun DbConnectionInfo.jinit_0 (this)
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_SCHEMA_SEP) "://")
    (setf (slot-value this 'f_USER_NAME_KEY) "?user=")
    (setf (slot-value this 'f_PASSWORD_KEY) "&password=")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_updateUrl_0) (cl-defgeneric jm_updateUrl_0 (this)))
(cl-defmethod jm_updateUrl_0 ((this DbConnectionInfo))
  (let (l_stringBuffer)
    (cl-block jreturn
        (jm_updateHost_0 this)
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getHost_0 this))
        (jm_append_1 l_stringBuffer (jm_getName_0 this))
        (jm_append_1 l_stringBuffer (jm_getUserNameKey_0 this))
        (jm_append_1 l_stringBuffer (jm_getUserName_0 this))
        (jm_append_1 l_stringBuffer (jm_getPasswordKey_0 this))
        (jm_append_1 l_stringBuffer (jm_getPassword_0 this))
        (setf (JR.lexicalField this 'f_url) (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getUrl_0) (cl-defgeneric jm_getUrl_0 (this)))
(cl-defmethod jm_getUrl_0 ((this DbConnectionInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_url)))))

    
(unless (fboundp 'jm_getJdbcDriver_0) (cl-defgeneric jm_getJdbcDriver_0 (this)))
(cl-defmethod jm_getJdbcDriver_0 ((this DbConnectionInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_jdbcDriver)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this DbConnectionInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getUserName_0) (cl-defgeneric jm_getUserName_0 (this)))
(cl-defmethod jm_getUserName_0 ((this DbConnectionInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userName)))))

    
(unless (fboundp 'jm_getPassword_0) (cl-defgeneric jm_getPassword_0 (this)))
(cl-defmethod jm_getPassword_0 ((this DbConnectionInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_password)))))

    
(unless (fboundp 'jm_updateHost_0) (cl-defgeneric jm_updateHost_0 (this)))
(cl-defmethod jm_updateHost_0 ((this DbConnectionInfo))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getSchema_0 this))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_SCHEMA_SEP))
        (jm_append_1 l_stringBuffer (jm_getServer_0 this))
        (if (and (not (null (jm_getPort_0 this))) (> (length (jm_getPort_0 this)) 1))
            (progn
            (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON))
            (jm_append_1 l_stringBuffer (jm_getPort_0 this))))
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (setf (JR.lexicalField this 'f_host) (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getHost_0) (cl-defgeneric jm_getHost_0 (this)))
(cl-defmethod jm_getHost_0 ((this DbConnectionInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_host)))))

    
(unless (fboundp 'jm_getSchema_0) (cl-defgeneric jm_getSchema_0 (this)))
(cl-defmethod jm_getSchema_0 ((this DbConnectionInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_schema)))))

    
(unless (fboundp 'jm_getServer_0) (cl-defgeneric jm_getServer_0 (this)))
(cl-defmethod jm_getServer_0 ((this DbConnectionInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_server)))))

    
(unless (fboundp 'jm_getPort_0) (cl-defgeneric jm_getPort_0 (this)))
(cl-defmethod jm_getPort_0 ((this DbConnectionInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_port)))))

    
(unless (fboundp 'jm_setJdbcDriver_1) (cl-defgeneric jm_setJdbcDriver_1 (this p1)))
(cl-defmethod jm_setJdbcDriver_1 ((this DbConnectionInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_jdbcDriver) l_value))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this DbConnectionInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_value)
        (jm_updateUrl_0 this))))

    
(unless (fboundp 'jm_setUserName_1) (cl-defgeneric jm_setUserName_1 (this p1)))
(cl-defmethod jm_setUserName_1 ((this DbConnectionInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userName) l_value)
        (jm_updateUrl_0 this))))

    
(unless (fboundp 'jm_setPassword_1) (cl-defgeneric jm_setPassword_1 (this p1)))
(cl-defmethod jm_setPassword_1 ((this DbConnectionInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_password) l_value)
        (jm_updateUrl_0 this))))

    
(unless (fboundp 'jm_setSchema_1) (cl-defgeneric jm_setSchema_1 (this p1)))
(cl-defmethod jm_setSchema_1 ((this DbConnectionInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_schema) l_value)
        (jm_updateUrl_0 this))))

    
(unless (fboundp 'jm_setServer_1) (cl-defgeneric jm_setServer_1 (this p1)))
(cl-defmethod jm_setServer_1 ((this DbConnectionInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_server) l_value)
        (jm_updateUrl_0 this))))

    
(unless (fboundp 'jm_setPort_1) (cl-defgeneric jm_setPort_1 (this p1)))
(cl-defmethod jm_setPort_1 ((this DbConnectionInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_port) l_value)
        (jm_updateUrl_0 this))))

    
(unless (fboundp 'jm_getUserNameKey_0) (cl-defgeneric jm_getUserNameKey_0 (this)))
(cl-defmethod jm_getUserNameKey_0 ((this DbConnectionInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_USER_NAME_KEY)))))

    
(unless (fboundp 'jm_getPasswordKey_0) (cl-defgeneric jm_getPasswordKey_0 (this)))
(cl-defmethod jm_getPasswordKey_0 ((this DbConnectionInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_PASSWORD_KEY)))))
(JR.inheritStatics "DbConnectionInfo" "DatabaseConnectionInfoInterface")


(JR.classPackage "DbConnectionInfo" "org.allbinary.business.init.db")

