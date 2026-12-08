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
;;;; package org.allbinary.data.tables.user.address

(defclass StreetAddressesEntity (AbSqlBean)
  ((f_logUtil :initform nil)
   (f_userName :initform nil)))

(JR.registerInterfaces (quote StreetAddressesEntity) (quote (StreetAddressesEntityInterface )))

    
(defun StreetAddressesEntity.jnew_0 ()
  (let ((this (make-instance 'StreetAddressesEntity)))
    (StreetAddressesEntity.jinit_0 this)
    this))

(defun StreetAddressesEntity.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBean" 1 this (UserDbInitInfo.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)))
  this)

    
(defun StreetAddressesEntity.jnew_1 (l_userName)
  (let ((this (make-instance 'StreetAddressesEntity)))
    (StreetAddressesEntity.jinit_1 this l_userName)
    this))

(defun StreetAddressesEntity.jinit_1 (this l_userName)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBean" 1 this (UserDbInitInfo.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_userName) l_userName)))
  this)

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this StreetAddressesEntity) l_index)
  (let (l_whereHashMap)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_whereHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_whereHashMap (UserData.jstatic_USERNAME) (JR.lexicalField this 'f_userName))
            (jm_put_2 l_whereHashMap (StreetAddressData.jstatic_ID) (jm_toString_0 l_index))
            (JR.superCall (quote AbSqlBean) (function jm_deleteWhere_1) this l_whereHashMap)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this "remove")))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "remove" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this StreetAddressesEntity) l_address)
  (let ()
    (cl-block jreturn
        (jm_add_2 this l_address (slot-value (TableDataFactory.jm_getInstance_0) 'f_INTEGER_MAX_VALUE_STRING)))))

    
(unless (fboundp 'jm_add_2) (cl-defgeneric jm_add_2 (this p1 p2)))
(cl-defmethod jm_add_2 ((this StreetAddressesEntity) l_address l_index)
  (let (l_values l_calendar l_time)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_values (BasicArrayListD.jnew_0))
            (jm_add_1 l_values l_index)
            (jm_add_1 l_values (JR.lexicalField this 'f_userName))
            (jm_add_1 l_values (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (jm_add_1 l_values (jm_getName_0 l_address))
            (jm_add_1 l_values (jm_getStreet_0 l_address))
            (jm_add_1 l_values (jm_getCity_0 l_address))
            (jm_add_1 l_values (jm_getState_0 l_address))
            (jm_add_1 l_values (jm_getCode_0 l_address))
            (jm_add_1 l_values (jm_getCountry_0 l_address))
            (setf l_calendar (Calendar.jm_getInstance_0))
            (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
            (jm_add_1 l_values l_time)
            (JR.superCall (quote AbSqlBean) (function jm_insert_1) this l_values)
            (jm_setDefault_1 this (jm_getLastId_0 this))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this "add")))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "add" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this StreetAddressesEntity) l_address)
  (let (l_addressHashMap l_whereKeyValuePairs)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_addressHashMap (jm_toHashMap_0 l_address))
            (setf l_whereKeyValuePairs (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_whereKeyValuePairs (StreetAddressData.jstatic_ID) (jm_getId_0 l_address))
            (jm_put_2 l_whereKeyValuePairs (UserData.jstatic_USERNAME) (JR.lexicalField this 'f_userName))
            (JR.superCall (quote AbSqlBean) (function jm_updateWhere_2) this l_whereKeyValuePairs l_addressHashMap)
            (jm_setDefault_1 this (jm_getId_0 l_address))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this "update")))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "add" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getLastId_0) (cl-defgeneric jm_getLastId_0 (this)))
(cl-defmethod jm_getLastId_0 ((this StreetAddressesEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_getLargestIntegerInColumnWhere_3) this (StreetAddressData.jstatic_ID) (UserData.jstatic_USERNAME) (JR.lexicalField this 'f_userName))))))

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this StreetAddressesEntity))
  (let (l_streetAddressVector l_keyAndValue l_addressList l_size l_addressHashMap l_streetAddress l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_streetAddressVector (BasicArrayListD.jnew_0))
            (setf l_keyAndValue (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_keyAndValue (UserData.jstatic_USERNAME) (JR.lexicalField this 'f_userName))
            (setf l_addressList (JR.superCall (quote AbSqlBean) (function jm_getRows_1) this l_keyAndValue))
            (setf l_size (jm_size_0 l_addressList))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_addressHashMap (jm_get_1 l_addressList l_index))
                (setf l_streetAddress (StreetAddress.jnew_1 l_addressHashMap))
                (if (not (null l_streetAddress))
                    (progn
                    (jm_add_1 l_streetAddressVector l_streetAddress))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn l_streetAddressVector)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this StreetAddressesEntity) l_index)
  (let (l_keyAndValue l_addressHashMap)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_keyAndValue (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_keyAndValue (UserData.jstatic_USERNAME) (JR.lexicalField this 'f_userName))
            (jm_put_2 l_keyAndValue (StreetAddressData.jstatic_ID) (jm_toString_0 l_index))
            (setf l_addressHashMap (JR.superCall (quote AbSqlBean) (function jm_getRow_1) this l_keyAndValue))
            (if (not (null l_addressHashMap))
                (progn
                (cl-return-from jreturn (StreetAddress.jnew_1 l_addressHashMap)))
                (progn
                (cl-return-from jreturn nil)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getDefault_0) (cl-defgeneric jm_getDefault_0 (this)))
(cl-defmethod jm_getDefault_0 ((this StreetAddressesEntity))
  (let (l_addressHashMap l_updateKeyAndValue l_streetAddress)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_addressHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (setf l_updateKeyAndValue (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_updateKeyAndValue (StreetAddressData.jstatic_DEFAULT) (StreetAddressData.jstatic_DEFAULT))
            (jm_put_2 l_updateKeyAndValue (UserData.jstatic_USERNAME) (JR.lexicalField this 'f_userName))
            (setf l_addressHashMap (JR.superCall (quote AbSqlBean) (function jm_getRow_1) this l_updateKeyAndValue))
            (if (not (null l_addressHashMap))
                (progn
                (setf l_streetAddress (StreetAddress.jnew_1 l_addressHashMap))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this "getDefault")))
                (cl-return-from jreturn l_streetAddress))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "No Default Address Found" this "getDefault")))
                (cl-return-from jreturn nil)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "getDefault" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setDefault_1) (cl-defgeneric jm_setDefault_1 (this p1)))
(cl-defmethod jm_setDefault_1 ((this StreetAddressesEntity) l_value)
  (let (l_updateKeyAndValue l_whereKeyAndValue l_streetAddress)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_updateKeyAndValue (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (setf l_whereKeyAndValue (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_whereKeyAndValue (UserData.jstatic_USERNAME) (JR.lexicalField this 'f_userName))
            (setf l_streetAddress (jm_getDefault_0 this))
            (if (not (null l_streetAddress))
                (progn
                (jm_put_2 l_updateKeyAndValue (StreetAddressData.jstatic_DEFAULT) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
                (jm_put_2 l_whereKeyAndValue (StreetAddressData.jstatic_ID) (jm_getId_0 l_streetAddress))
                (JR.superCall (quote AbSqlBean) (function jm_updateWhere_2) this l_whereKeyAndValue l_updateKeyAndValue)))
            (jm_put_2 l_whereKeyAndValue (StreetAddressData.jstatic_ID) l_value)
            (jm_put_2 l_updateKeyAndValue (StreetAddressData.jstatic_DEFAULT) (StreetAddressData.jstatic_DEFAULT))
            (JR.superCall (quote AbSqlBean) (function jm_updateWhere_2) this l_whereKeyAndValue l_updateKeyAndValue)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this "setDefault")))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "setShippingAddress" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getUserName_0) (cl-defgeneric jm_getUserName_0 (this)))
(cl-defmethod jm_getUserName_0 ((this StreetAddressesEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userName)))))

    
(unless (fboundp 'jm_createTableStatement_0) (cl-defgeneric jm_createTableStatement_0 (this)))
(cl-defmethod jm_createTableStatement_0 ((this StreetAddressesEntity))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CREATE_TABLE)) (jm_getTableName_0 this)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_START)) (StreetAddressData.jstatic_ID)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)) (UserData.jstatic_USERNAME)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (StreetAddressData.jstatic_DEFAULT)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (StreetAddressData.jstatic_NAME)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (StreetAddressData.jstatic_STREET)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (StreetAddressData.jstatic_CITY)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (StreetAddressData.jstatic_STATE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (StreetAddressData.jstatic_CODE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (StreetAddressData.jstatic_COUNTRY)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_PRIMARY_KEY)) (StreetAddressData.jstatic_ID)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_END))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_createTable_0) (cl-defgeneric jm_createTable_0 (this)))
(cl-defmethod jm_createTable_0 ((this StreetAddressesEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_createTable_1) this (jm_createTableStatement_0 this))))))

    
(unless (fboundp 'jm_drop_0) (cl-defgeneric jm_drop_0 (this)))
(cl-defmethod jm_drop_0 ((this StreetAddressesEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_dropTable_0) this)))))

    
(unless (fboundp 'jm_dropTable_0) (cl-defgeneric jm_dropTable_0 (this)))
(cl-defmethod jm_dropTable_0 ((this StreetAddressesEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_dropTable_0) this)))))
(JR.inheritStatics "StreetAddressesEntity" "AbSqlBean")
(JR.inheritStatics "StreetAddressesEntity" "StreetAddressesEntityInterface")


(JR.classPackage "StreetAddressesEntity" "org.allbinary.data.tables.user.address")

