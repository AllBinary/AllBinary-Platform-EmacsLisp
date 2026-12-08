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
;;;; package org.allbinary.data.tables.user

(defclass UserEntity (AbSqlBean)
  ((f_logUtil :initform nil)
   (f_tableName :initform nil)
   (f_COMMAND_SUCCESS_FOR_USER :initform nil)
   (f_PASSWORD_LABEL :initform nil)
   (f_EQUALS :initform nil)
   (f_COMMAND_SUCCESS_BUT_LOGIN_FAILED :initform nil)
   (f_INVALID_PASSWORD_LABEL :initform nil)
   (f_NOT_EQUAL :initform nil)
   (f_END_QUOTES :initform nil)))

(JR.registerInterfaces (quote UserEntity) (quote (UserEntityInterface )))

    
(defun UserEntity.jnew_0 ()
  (let ((this (make-instance 'UserEntity)))
    (UserEntity.jinit_0 this)
    this))

(defun UserEntity.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBean" 1 this (UserDbInitInfo.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_tableName) "user")
    (setf (slot-value this 'f_COMMAND_SUCCESS_FOR_USER) "Command Success for user: ")
    (setf (slot-value this 'f_PASSWORD_LABEL) " Password: ")
    (setf (slot-value this 'f_EQUALS) "==")
    (setf (slot-value this 'f_COMMAND_SUCCESS_BUT_LOGIN_FAILED) "Command Success but login failed for user: ")
    (setf (slot-value this 'f_INVALID_PASSWORD_LABEL) (JR.unescape " Password: \\n\\\""))
    (setf (slot-value this 'f_NOT_EQUAL) (JR.unescape "\\\"!=\\\""))
    (setf (slot-value this 'f_END_QUOTES) (slot-value (CommonSeps.jm_getInstance_0) 'f_QUOTE)) nil)
        (jm_setTableName_1 this (JR.lexicalField this 'f_tableName))))
  this)

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this UserEntity) l_values)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.superCall (quote AbSqlBean) (function jm_insert_1) this l_values)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this (JR.lexicalField this 'f_INSERT))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (JR.lexicalField this 'f_INSERT) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getAdministrators_0) (cl-defgeneric jm_getAdministrators_0 (this)))
(cl-defmethod jm_getAdministrators_0 ((this UserEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getUsersWithRole_1 this (slot-value (UserRoleFactory.jm_getInstance_0) 'f_ADMINISTRATOR))))))

    
(unless (fboundp 'jm_getStoreManagers_1) (cl-defgeneric jm_getStoreManagers_1 (this p1)))
(cl-defmethod jm_getStoreManagers_1 ((this UserEntity) l_storeFrontInterface)
  (let (l_keysAndValues l_usersVector l_usersHashMapVector l_size l_userHashMap l_i)
    (cl-block jreturn
        (setf l_keysAndValues (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_usersVector (BasicArrayListD.jnew_0))
        (jm_put_2 l_keysAndValues (JR.toString (UserRoleData.jstatic_NAME)) (JR.toString (slot-value (UserRoleFactory.jm_getInstance_0) 'f_STOREMANAGER)))
        (jm_put_2 l_keysAndValues (UserData.jstatic_PERMISSIONS) (jm_getName_0 l_storeFrontInterface))
        (setf l_usersHashMapVector (JR.superCall (quote AbSqlBean) (function jm_getRows_1) this l_keysAndValues))
        (setf l_size (jm_size_0 l_usersHashMapVector))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_userHashMap (jm_get_1 l_usersHashMapVector l_i))
            (if (not (null l_userHashMap))
                (progn
                (jm_add_1 l_usersVector (User.jnew_1 l_userHashMap)))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_usersVector))))

    
(unless (fboundp 'jm_getCustomers_0) (cl-defgeneric jm_getCustomers_0 (this)))
(cl-defmethod jm_getCustomers_0 ((this UserEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getUsersWithRole_1 this (slot-value (UserRoleFactory.jm_getInstance_0) 'f_CUSTOMER))))))

    
(unless (fboundp 'jm_getUsersWithRole_1) (cl-defgeneric jm_getUsersWithRole_1 (this p1)))
(cl-defmethod jm_getUsersWithRole_1 ((this UserEntity) l_userRole)
  (let (l_keysAndValues l_usersVector l_usersHashMapVector l_size l_userHashMap l_index)
    (cl-block jreturn
        (setf l_keysAndValues (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_usersVector (BasicArrayListD.jnew_0))
        (jm_put_2 l_keysAndValues (JR.toString (UserRoleData.jstatic_NAME)) (jm_toString_0 l_userRole))
        (setf l_usersHashMapVector (JR.superCall (quote AbSqlBean) (function jm_getRows_1) this l_keysAndValues))
        (setf l_size (jm_size_0 l_usersHashMapVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_userHashMap (jm_get_1 l_usersHashMapVector l_index))
            (if (not (null l_userHashMap))
                (progn
                (jm_add_1 l_usersVector (User.jnew_1 l_userHashMap)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_usersVector))))

    
(unless (fboundp 'jm_getUsers_1) (cl-defgeneric jm_getUsers_1 (this p1)))
(cl-defmethod jm_getUsers_1 ((this UserEntity) l_storeFrontInterface)
  (let (l_keysAndValues l_usersVector l_usersHashMapVector l_size l_userHashMap l_index)
    (cl-block jreturn
        (setf l_keysAndValues (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_usersVector (BasicArrayListD.jnew_0))
        (jm_put_2 l_keysAndValues (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) (jm_getName_0 l_storeFrontInterface))
        (setf l_usersHashMapVector (JR.superCall (quote AbSqlBean) (function jm_getRows_1) this l_keysAndValues))
        (setf l_size (jm_size_0 l_usersHashMapVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_userHashMap (jm_get_1 l_usersHashMapVector l_index))
            (if (not (null l_userHashMap))
                (progn
                (jm_add_1 l_usersVector (User.jnew_1 l_userHashMap)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_usersVector))))

    
(unless (fboundp 'jm_getUser_1) (cl-defgeneric jm_getUser_1 (this p1)))
(cl-defmethod jm_getUser_1 ((this UserEntity) l_userName)
  (let (l_row l_userHashMap)
    (cl-block jreturn
        (setf l_row (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_row (UserData.jstatic_USERNAME) l_userName)
        (setf l_userHashMap (JR.superCall (quote AbSqlBean) (function jm_getRow_1) this l_row))
        (if (not (null l_userHashMap))
            (progn
            (cl-return-from jreturn (CreateUserFactory.jm_getInstance_1 l_userHashMap)))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_deleteWhere_2) (cl-defgeneric jm_deleteWhere_2 (this p1 p2)))
(cl-defmethod jm_deleteWhere_2 ((this UserEntity) l_key l_value)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.superCall (quote AbSqlBean) (function jm_deleteWhere_2) this l_key l_value)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this "deleteWhere")))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "deleteWhere" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_login_2) (cl-defgeneric jm_login_2 (this p1 p2)))
(cl-defmethod jm_login_2 ((this UserEntity) l_userName l_password)
  (let (l_isUserNameAndPasswordCorrect l_result l_encryption l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_isUserNameAndPasswordCorrect 0)
            (setf l_result (JR.superCall (quote AbSqlBean) (function jm_getField_3) this (UserData.jstatic_USERNAME) l_userName (UserData.jstatic_PASSWORD)))
            (setf l_encryption (JR.superCall (quote AbSqlBean) (function jm_getField_3) this (UserData.jstatic_USERNAME) l_userName (slot-value (EntryData.jm_getInstance_0) 'f_ENCRYPTION)))
            (if (and (not (null l_encryption)) (/= (JR.compareTo l_encryption (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)) 0))
                (progn
                (setf l_isUserNameAndPasswordCorrect (JR.compareTo l_result (jm_encrypt_1 (SuperCrypt.jnew_1 (jm_intValue_0 l_encryption)) l_password))))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat "Command Success but login failed for user: " l_userName) " because user did not exist") this "login")))
                (cl-return-from jreturn (GLOBALS2.jstatic_LOGINFAILED))))
            (if (= l_isUserNameAndPasswordCorrect 0)
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                    (progn
                    (setf l_stringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_COMMAND_SUCCESS_FOR_USER))
                    (jm_append_1 l_stringBuffer l_userName)
                    (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_PASSWORD_LABEL))
                    (jm_append_1 l_stringBuffer l_password)
                    (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_EQUALS))
                    (jm_append_1 l_stringBuffer l_result)
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "login")))
                (cl-return-from jreturn (GLOBALS2.jstatic_LOGINSUCCESS)))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                    (progn
                    (setf l_stringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_COMMAND_SUCCESS_BUT_LOGIN_FAILED))
                    (jm_append_1 l_stringBuffer l_userName)
                    (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_INVALID_PASSWORD_LABEL))
                    (jm_append_1 l_stringBuffer (jm_encrypt_1 (SuperCrypt.jnew_1 (jm_intValue_0 l_encryption)) l_password))
                    (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_NOT_EQUAL))
                    (jm_append_1 l_stringBuffer l_result)
                    (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_END_QUOTES))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "login")))
                (cl-return-from jreturn (GLOBALS2.jstatic_LOGINFAILED))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "login" l_e)))
            (cl-return-from jreturn "Error"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this UserEntity) l_userName l_updatedValues)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AbSqlBean) (function jm_updateWhere_3) this (UserData.jstatic_USERNAME) l_userName l_updatedValues))))

    
(unless (fboundp 'jm_dropTables_0) (cl-defgeneric jm_dropTables_0 (this)))
(cl-defmethod jm_dropTables_0 ((this UserEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_dropTable_0) this)))))

    
(unless (fboundp 'jm_createTableStatement_0) (cl-defgeneric jm_createTableStatement_0 (this)))
(cl-defmethod jm_createTableStatement_0 ((this UserEntity))
  (let (l_entryData l_stringBuffer)
    (cl-block jreturn
        (setf l_entryData (EntryData.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CREATE_TABLE)) (JR.lexicalField this 'f_tableName)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_START)) (UserData.jstatic_USERNAME)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (UserData.jstatic_PREFIXNAME)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (UserData.jstatic_FIRSTNAME)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (UserData.jstatic_LASTNAME)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (UserData.jstatic_MIDDLENAME)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (UserData.jstatic_SUFFIXNAME)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (UserData.jstatic_COMPANY)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (UserData.jstatic_POSITIONATCOMPANY)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (UserData.jstatic_MAINEMAIL)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (UserData.jstatic_SECONDARYEMAIL)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (UserData.jstatic_HOMEPHONE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (UserData.jstatic_CELLPHONE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (UserData.jstatic_WORKPHONE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (UserData.jstatic_OTHERCONTACT)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (UserData.jstatic_ELECTRONICDEVICE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (UserData.jstatic_FAX)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (JR.toString (UserRoleData.jstatic_NAME))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (UserData.jstatic_CONFIGURATION)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL)) (UserData.jstatic_PERMISSIONS)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (slot-value l_entryData 'f_ENCRYPTION)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (UserData.jstatic_SECRET)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (UserData.jstatic_PASSWORD)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (slot-value l_entryData 'f_ENABLE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN)) (slot-value l_entryData 'f_TIMECREATED)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (slot-value l_entryData 'f_LASTMODIFIED)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_PRIMARY_KEY)) (UserData.jstatic_USERNAME)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_END))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_createTable_0) (cl-defgeneric jm_createTable_0 (this)))
(cl-defmethod jm_createTable_0 ((this UserEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_createTable_1) this (jm_createTableStatement_0 this))))))

    
(unless (fboundp 'jm_dropTable_0) (cl-defgeneric jm_dropTable_0 (this)))
(cl-defmethod jm_dropTable_0 ((this UserEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_dropTable_0) this)))))
(JR.inheritStatics "UserEntity" "AbSqlBean")
(JR.inheritStatics "UserEntity" "UserEntityInterface")


(JR.classPackage "UserEntity" "org.allbinary.data.tables.user")

