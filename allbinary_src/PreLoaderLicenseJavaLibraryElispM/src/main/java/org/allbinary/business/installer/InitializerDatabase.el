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
;;;; package org.allbinary.business.installer

(defclass InitializerDatabase (JObject)
  ((f_logUtil :initform nil)
   (f_adminDbUserName :initform nil)
   (f_adminDbPassword :initform nil)
   (f_adminJdbcDriver :initform nil)
   (f_adminSchema :initform nil)
   (f_adminServer :initform nil)
   (f_adminPort :initform nil)
   (f_initDb :initform nil)))

(defvar InitializerDatabase.jcell_MAXDB :jnone)
(defun InitializerDatabase.jstatic_MAXDB ()
  (when (eq InitializerDatabase.jcell_MAXDB :jnone) (setq InitializerDatabase.jcell_MAXDB 0) (setq InitializerDatabase.jcell_MAXDB 30))
  InitializerDatabase.jcell_MAXDB)
(defun InitializerDatabase.jset_MAXDB (value) (setq InitializerDatabase.jcell_MAXDB value))
(gv-define-simple-setter InitializerDatabase.jstatic_MAXDB InitializerDatabase.jset_MAXDB)

(defvar InitializerDatabase.jcell_MAX :jnone)
(defun InitializerDatabase.jstatic_MAX ()
  (when (eq InitializerDatabase.jcell_MAX :jnone) (setq InitializerDatabase.jcell_MAX 0) (setq InitializerDatabase.jcell_MAX 16))
  InitializerDatabase.jcell_MAX)
(defun InitializerDatabase.jset_MAX (value) (setq InitializerDatabase.jcell_MAX value))
(gv-define-simple-setter InitializerDatabase.jstatic_MAX InitializerDatabase.jset_MAX)

(defvar InitializerDatabase.jcell_MIN :jnone)
(defun InitializerDatabase.jstatic_MIN ()
  (when (eq InitializerDatabase.jcell_MIN :jnone) (setq InitializerDatabase.jcell_MIN 0) (setq InitializerDatabase.jcell_MIN 4))
  InitializerDatabase.jcell_MIN)
(defun InitializerDatabase.jset_MIN (value) (setq InitializerDatabase.jcell_MIN value))
(gv-define-simple-setter InitializerDatabase.jstatic_MIN InitializerDatabase.jset_MIN)

(defvar InitializerDatabase.jcell_MINPASSWORD :jnone)
(defun InitializerDatabase.jstatic_MINPASSWORD ()
  (when (eq InitializerDatabase.jcell_MINPASSWORD :jnone) (setq InitializerDatabase.jcell_MINPASSWORD 0) (setq InitializerDatabase.jcell_MINPASSWORD 0))
  InitializerDatabase.jcell_MINPASSWORD)
(defun InitializerDatabase.jset_MINPASSWORD (value) (setq InitializerDatabase.jcell_MINPASSWORD value))
(gv-define-simple-setter InitializerDatabase.jstatic_MINPASSWORD InitializerDatabase.jset_MINPASSWORD)

    
(defun InitializerDatabase.jnew_2 (l_abeClientInformation l_map)
  (let ((this (make-instance 'InitializerDatabase)))
    (InitializerDatabase.jinit_2 this l_abeClientInformation l_map)
    this))

(defun InitializerDatabase.jinit_2 (this l_abeClientInformation l_map)
  (JR.overload (list
    (list (function InitializerDatabase.jinit_2__1) (list "?" "L:AbeClientInformationInterface" "L:Map"))
    (list (function InitializerDatabase.jinit_2__2) (list "?" "L:AbeClientInformationInterface" "L:HashMap"))) this l_abeClientInformation l_map))

(defun InitializerDatabase.jinit_2__1 (this l_abeClientInformation l_map)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
  (let (l_stringBuffer l_hashMap l_keys l_keyArray l_size l_key l_values l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_keys (jm_keySet_0 l_map))
        (setf l_keyArray (jm_toArray_0 l_keys))
        (setf l_size (length l_keyArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_key (aref l_keyArray l_index))
            (setf l_values (jm_get_1 l_map l_key))
            (jm_put_2 l_hashMap (JR.newString l_key) (JR.newString (aref l_values 0)))
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (jm_append_1 l_stringBuffer "key: ")
            (jm_append_1 l_stringBuffer l_key)
            (jm_append_1 l_stringBuffer " Value: ")
            (jm_append_1 l_stringBuffer (aref l_values 0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "getFormData()"))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_getFormData_2 this l_abeClientInformation l_hashMap)))
  this)

    
(defun InitializerDatabase.jinit_2__2 (this l_abeClientInformation l_initHashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_getFormData_2 this l_abeClientInformation l_initHashMap)))
  this)

    
(unless (fboundp 'jm_getFormData_2) (cl-defgeneric jm_getFormData_2 (this p1 p2)))
(cl-defmethod jm_getFormData_2 ((this InitializerDatabase) l_abeClientInformation l_hashMap)
  (let (l_initializerData l_dbConnectionInfo l_adminDbName)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_initializerData (InitializerData.jm_getInstance_0))
            (jm_setAdminDbUserName_1 this (jm_get_1 l_hashMap (slot-value l_initializerData 'f_DBUSER)))
            (jm_setAdminDbPassword_1 this (jm_get_1 l_hashMap (slot-value l_initializerData 'f_DBPASSWORD)))
            (jm_setAdminJdbcDriver_1 this (jm_get_1 l_hashMap (slot-value l_initializerData 'f_ADMINJDBCDRIVER)))
            (jm_setAdminSchema_1 this (jm_get_1 l_hashMap (slot-value l_initializerData 'f_ADMINSCHEMA)))
            (jm_setAdminServer_1 this (jm_get_1 l_hashMap (slot-value l_initializerData 'f_ADMINSERVER)))
            (jm_setAdminPort_1 this (jm_get_1 l_hashMap (slot-value l_initializerData 'f_ADMINPORT)))
            (setf l_dbConnectionInfo (DbConnectionInfo.jnew_0))
            (setf l_adminDbName (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (jm_setJdbcDriver_1 l_dbConnectionInfo (jm_getAdminJdbcDriver_0 this))
            (jm_setName_1 l_dbConnectionInfo l_adminDbName)
            (jm_setUserName_1 l_dbConnectionInfo (jm_getAdminDbUserName_0 this))
            (jm_setPassword_1 l_dbConnectionInfo (jm_getAdminDbPassword_0 this))
            (jm_setSchema_1 l_dbConnectionInfo (jm_getAdminSchema_0 this))
            (jm_setServer_1 l_dbConnectionInfo (jm_getAdminServer_0 this))
            (jm_setPort_1 l_dbConnectionInfo (jm_getAdminPort_0 this))
            (setf (JR.lexicalField this 'f_initDb) (DynamicInitDb.jnew_2 l_abeClientInformation l_dbConnectionInfo))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Unable to get form data" this "getFormData()" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isJdbcDriverValid_1) (cl-defgeneric jm_isJdbcDriverValid_1 (this p1)))
(cl-defmethod jm_isJdbcDriverValid_1 ((this InitializerDatabase) l_jdbcDriverClassPathString)
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_newInstance_0 (Class.jm_forName_1 l_jdbcDriverClassPathString))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADERERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this InitializerDatabase))
  (let (l_isValid l_stringValidationUtil)
    (cl-block jreturn
        (setf l_isValid t)
        (if (not (jm_isJdbcDriverValid_1 this (JR.lexicalField this 'f_adminJdbcDriver)))
            (progn
            (setf l_isValid nil)))
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_adminDbUserName) (InitializerDatabase.jstatic_MIN) (InitializerDatabase.jstatic_MAX)))
            (progn
            (setf l_isValid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_adminDbPassword) (InitializerDatabase.jstatic_MINPASSWORD) (InitializerDatabase.jstatic_MAX)))
            (progn
            (setf l_isValid nil)))
        (cl-return-from jreturn l_isValid))))

    
(unless (fboundp 'jm_getJdbcDriverValidationInfo_1) (cl-defgeneric jm_getJdbcDriverValidationInfo_1 (this p1)))
(cl-defmethod jm_getJdbcDriverValidationInfo_1 ((this InitializerDatabase) l_jdbcDriver)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "The JDBC driver (")
        (jm_append_1 l_stringBuffer l_jdbcDriver)
        (jm_append_1 l_stringBuffer ") you have provided is not valid.<br/>")
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getInvalidInfo_0) (cl-defgeneric jm_getInvalidInfo_0 (this)))
(cl-defmethod jm_getInvalidInfo_0 ((this InitializerDatabase))
  (let (l_isValid l_isJdbcDriversValid l_stringBuffer l_stringValidationUtil)
    (cl-block jreturn
        (setf l_isValid t)
        (setf l_isJdbcDriversValid t)
        (setf l_stringBuffer (StringMaker.jnew_0))
        (if (not (jm_isJdbcDriverValid_1 this (JR.lexicalField this 'f_adminJdbcDriver)))
            (progn
            (setf l_isJdbcDriversValid nil)
            (jm_append_1 l_stringBuffer (jm_getJdbcDriverValidationInfo_1 this (jm_getAdminJdbcDriver_0 this)))))
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_adminDbUserName) (InitializerDatabase.jstatic_MIN) (InitializerDatabase.jstatic_MAX)))
            (progn
            (jm_append_1 l_stringBuffer (JR.concat (JR.concat (JR.concat (JR.concat "Admin username should be < " (JR.str (InitializerDatabase.jstatic_MAX))) " and > ") (JR.str (InitializerDatabase.jstatic_MIN))) " characters in length.<br />"))))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_adminDbPassword) (InitializerDatabase.jstatic_MINPASSWORD) (InitializerDatabase.jstatic_MAX)))
            (progn
            (jm_append_1 l_stringBuffer (JR.concat (JR.concat (JR.concat (JR.concat "Admin password should be < " (JR.str (InitializerDatabase.jstatic_MAX))) " and > ") (JR.str (InitializerDatabase.jstatic_MINPASSWORD))) " characters in length.<br />"))))
        (if (not l_isJdbcDriversValid)
            (progn
            (jm_append_1 l_stringBuffer (jm_getJdbcDriverSolutionInfo_0 (InitializerData.jm_getInstance_0)))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_createUsers_0) (cl-defgeneric jm_createUsers_0 (this)))
(cl-defmethod jm_createUsers_0 ((this InitializerDatabase))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_addUsers_0 (JR.lexicalField this 'f_initDb))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Unable to Create Users" this "createUsers()" l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_createDatabases_0) (cl-defgeneric jm_createDatabases_0 (this)))
(cl-defmethod jm_createDatabases_0 ((this InitializerDatabase))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_addDatabases_0 (JR.lexicalField this 'f_initDb))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Unable to Create Databases" this "createDatabases()" l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_createTables_0) (cl-defgeneric jm_createTables_0 (this)))
(cl-defmethod jm_createTables_0 ((this InitializerDatabase))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_addTables_0 (JR.lexicalField this 'f_initDb))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Unable to Create Tables" this "createTables()" l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getAdminDbUserName_0) (cl-defgeneric jm_getAdminDbUserName_0 (this)))
(cl-defmethod jm_getAdminDbUserName_0 ((this InitializerDatabase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_adminDbUserName)))))

    
(unless (fboundp 'jm_setAdminDbUserName_1) (cl-defgeneric jm_setAdminDbUserName_1 (this p1)))
(cl-defmethod jm_setAdminDbUserName_1 ((this InitializerDatabase) l_adminDbUserName)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_adminDbUserName) l_adminDbUserName))))

    
(unless (fboundp 'jm_getAdminDbPassword_0) (cl-defgeneric jm_getAdminDbPassword_0 (this)))
(cl-defmethod jm_getAdminDbPassword_0 ((this InitializerDatabase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_adminDbPassword)))))

    
(unless (fboundp 'jm_setAdminDbPassword_1) (cl-defgeneric jm_setAdminDbPassword_1 (this p1)))
(cl-defmethod jm_setAdminDbPassword_1 ((this InitializerDatabase) l_adminDbPassword)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_adminDbPassword) l_adminDbPassword))))

    
(unless (fboundp 'jm_getAdminJdbcDriver_0) (cl-defgeneric jm_getAdminJdbcDriver_0 (this)))
(cl-defmethod jm_getAdminJdbcDriver_0 ((this InitializerDatabase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_adminJdbcDriver)))))

    
(unless (fboundp 'jm_setAdminJdbcDriver_1) (cl-defgeneric jm_setAdminJdbcDriver_1 (this p1)))
(cl-defmethod jm_setAdminJdbcDriver_1 ((this InitializerDatabase) l_adminJdbcDriver)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_adminJdbcDriver) l_adminJdbcDriver))))

    
(unless (fboundp 'jm_getAdminSchema_0) (cl-defgeneric jm_getAdminSchema_0 (this)))
(cl-defmethod jm_getAdminSchema_0 ((this InitializerDatabase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_adminSchema)))))

    
(unless (fboundp 'jm_setAdminSchema_1) (cl-defgeneric jm_setAdminSchema_1 (this p1)))
(cl-defmethod jm_setAdminSchema_1 ((this InitializerDatabase) l_adminSchema)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_adminSchema) l_adminSchema))))

    
(unless (fboundp 'jm_getAdminServer_0) (cl-defgeneric jm_getAdminServer_0 (this)))
(cl-defmethod jm_getAdminServer_0 ((this InitializerDatabase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_adminServer)))))

    
(unless (fboundp 'jm_setAdminServer_1) (cl-defgeneric jm_setAdminServer_1 (this p1)))
(cl-defmethod jm_setAdminServer_1 ((this InitializerDatabase) l_adminServer)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_adminServer) l_adminServer))))

    
(unless (fboundp 'jm_getAdminPort_0) (cl-defgeneric jm_getAdminPort_0 (this)))
(cl-defmethod jm_getAdminPort_0 ((this InitializerDatabase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_adminPort)))))

    
(unless (fboundp 'jm_setAdminPort_1) (cl-defgeneric jm_setAdminPort_1 (this p1)))
(cl-defmethod jm_setAdminPort_1 ((this InitializerDatabase) l_adminPort)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_adminPort) l_adminPort))))


(JR.classPackage "InitializerDatabase" "org.allbinary.business.installer")

