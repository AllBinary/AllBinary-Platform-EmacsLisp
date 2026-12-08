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
;;;; package org.allbinary.data.tables.user.commerce.money.payment

(defclass PaymentEntity (AbSqlBean)
  ((f_logUtil :initform nil)
   (f_tableName :initform nil)))

(JR.registerInterfaces (quote PaymentEntity) (quote (PaymentEntityInterface )))

    
(defun PaymentEntity.jnew_0 ()
  (let ((this (make-instance 'PaymentEntity)))
    (PaymentEntity.jinit_0 this)
    this))

(defun PaymentEntity.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBean" 1 this (UserDbInitInfo.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_tableName) "payment") nil)
        (jm_setTableName_1 this (JR.lexicalField this 'f_tableName))))
  this)

    
(unless (fboundp 'jm_getLastId_1) (cl-defgeneric jm_getLastId_1 (this p1)))
(cl-defmethod jm_getLastId_1 ((this PaymentEntity) l_userName)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_getLargestIntegerInColumnWhere_3) this (PaymentData.jstatic_ID) (UserData.jstatic_USERNAME) l_userName)))))

    
(unless (fboundp 'jm_setDefault_2) (cl-defgeneric jm_setDefault_2 (this p1 p2)))
(cl-defmethod jm_setDefault_2 ((this PaymentEntity) l_userName l_index)
  (let (l_updateKeyAndValue l_whereKeyAndValue l_paymentInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_updateKeyAndValue (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (setf l_whereKeyAndValue (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_whereKeyAndValue (UserData.jstatic_USERNAME) l_userName)
            (setf l_paymentInterface (jm_getDefault_1 this l_userName))
            (if (not (null l_paymentInterface))
                (progn
                (jm_put_2 l_updateKeyAndValue (slot-value (EntryData.jm_getInstance_0) 'f_DEFAULT) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
                (jm_put_2 l_whereKeyAndValue (PaymentData.jstatic_ID) (jm_getId_0 l_paymentInterface))
                (JR.superCall (quote AbSqlBean) (function jm_updateWhere_2) this l_whereKeyAndValue l_updateKeyAndValue)))
            (jm_put_2 l_updateKeyAndValue (slot-value (EntryData.jm_getInstance_0) 'f_DEFAULT) (slot-value (EntryData.jm_getInstance_0) 'f_DEFAULT))
            (jm_put_2 l_whereKeyAndValue (PaymentData.jstatic_ID) (jm_toString_0 l_index))
            (JR.superCall (quote AbSqlBean) (function jm_updateWhere_2) this l_whereKeyAndValue l_updateKeyAndValue)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this "setDefault")))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "setDefault" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this PaymentEntity) l_userName)
  (let (l_paymentVector l_keyAndValue l_paymentList l_size l_paymentHashMap l_payment l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_paymentVector (BasicArrayListD.jnew_0))
            (setf l_keyAndValue (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_keyAndValue (UserData.jstatic_USERNAME) l_userName)
            (setf l_paymentList (JR.superCall (quote AbSqlBean) (function jm_getRows_1) this l_keyAndValue))
            (setf l_size (jm_size_0 l_paymentList))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_paymentHashMap (jm_get_1 l_paymentList l_index))
                (setf l_payment (Payment.jnew_1 l_paymentHashMap))
                (if (not (null l_payment))
                    (progn
                    (jm_add_1 l_paymentVector l_payment))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn l_paymentVector)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getDefault_1) (cl-defgeneric jm_getDefault_1 (this p1)))
(cl-defmethod jm_getDefault_1 ((this PaymentEntity) l_userName)
  (let (l_paymentHashMap l_updateKeyAndValue l_payment)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_paymentHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (setf l_updateKeyAndValue (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_updateKeyAndValue (slot-value (EntryData.jm_getInstance_0) 'f_DEFAULT) (slot-value (EntryData.jm_getInstance_0) 'f_DEFAULT))
            (jm_put_2 l_updateKeyAndValue (UserData.jstatic_USERNAME) l_userName)
            (setf l_paymentHashMap (JR.superCall (quote AbSqlBean) (function jm_getRow_1) this l_updateKeyAndValue))
            (if (not (null l_paymentHashMap))
                (progn
                (setf l_payment (Payment.jnew_1 l_paymentHashMap))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this "getDefault")))
                (cl-return-from jreturn l_payment))
                (progn
                (cl-return-from jreturn nil)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "getDefault" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_remove_2) (cl-defgeneric jm_remove_2 (this p1 p2)))
(cl-defmethod jm_remove_2 ((this PaymentEntity) l_userName l_index)
  (let (l_whereHashMap)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_whereHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_whereHashMap (UserData.jstatic_USERNAME) l_userName)
            (jm_put_2 l_whereHashMap (PaymentData.jstatic_ID) (jm_toString_0 l_index))
            (JR.superCall (quote AbSqlBean) (function jm_deleteWhere_1) this l_whereHashMap)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this "remove")))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "remove" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_add_2) (cl-defgeneric jm_add_2 (this p1 p2)))
(cl-defmethod jm_add_2 ((this PaymentEntity) l_userName l_paymentInterface)
  (let (l_vector l_random l_calendar l_time)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_vector (BasicArrayListD.jnew_0))
            (jm_add_1 l_vector (jm_getNext_0 (PaymentIdGenerator.jnew_0)))
            (jm_add_1 l_vector l_userName)
            (jm_add_1 l_vector (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (jm_add_1 l_vector (jm_getName_0 l_paymentInterface))
            (jm_add_1 l_vector (jm_getType_0 l_paymentInterface))
            (jm_add_1 l_vector (jm_getExpiration_0 l_paymentInterface))
            (setf l_random (jm_nextInt_1 (Random.jnew_0) (SuperCrypt.jstatic_KEYMAX)))
            (jm_add_1 l_vector (jm_encrypt_1 (SuperCrypt.jnew_1 l_random) (jm_getNumber_0 l_paymentInterface)))
            (jm_add_1 l_vector (jm_toString_0 l_random))
            (setf l_calendar (Calendar.jm_getInstance_0))
            (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
            (jm_add_1 l_vector l_time)
            (JR.superCall (quote AbSqlBean) (function jm_insert_1) this l_vector)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this "add")))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "add" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_createTableStatement_0) (cl-defgeneric jm_createTableStatement_0 (this)))
(cl-defmethod jm_createTableStatement_0 ((this PaymentEntity))
  (let (l_entryData l_stringBuffer)
    (cl-block jreturn
        (setf l_entryData (EntryData.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CREATE_TABLE)) (JR.lexicalField this 'f_tableName)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_START)) (PaymentData.jstatic_ID)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)) (UserData.jstatic_USERNAME)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (slot-value l_entryData 'f_DEFAULT)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (PaymentData.jstatic_NAME)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (PaymentData.jstatic_TYPE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (PaymentData.jstatic_EXPIRATION)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (PaymentData.jstatic_NUMBER)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (slot-value l_entryData 'f_ENCRYPTION)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (slot-value l_entryData 'f_TIMECREATED)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_PRIMARY_KEY)) (PaymentData.jstatic_ID)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_END))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_createTable_0) (cl-defgeneric jm_createTable_0 (this)))
(cl-defmethod jm_createTable_0 ((this PaymentEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_createTable_1) this (jm_createTableStatement_0 this))))))

    
(unless (fboundp 'jm_drop_0) (cl-defgeneric jm_drop_0 (this)))
(cl-defmethod jm_drop_0 ((this PaymentEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_dropTable_0) this)))))

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this PaymentEntity) l_values)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AbSqlBean) (function jm_insert_1) this l_values))))

    
(unless (fboundp 'jm_dropTable_0) (cl-defgeneric jm_dropTable_0 (this)))
(cl-defmethod jm_dropTable_0 ((this PaymentEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_dropTable_0) this)))))
(JR.inheritStatics "PaymentEntity" "AbSqlBean")
(JR.inheritStatics "PaymentEntity" "PaymentEntityInterface")


(JR.classPackage "PaymentEntity" "org.allbinary.data.tables.user.commerce.money.payment")

