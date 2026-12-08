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
;;;; package org.allbinary.data.tables.user.commerce.money.payment.transaction

(defclass TransactionResultEntity (AbSqlBean)
  ((f_logUtil :initform nil)
   (f_tableName :initform nil)))

(JR.registerInterfaces (quote TransactionResultEntity) (quote (TransactionResultEntityInterface )))

    
(defun TransactionResultEntity.jnew_0 ()
  (let ((this (make-instance 'TransactionResultEntity)))
    (TransactionResultEntity.jinit_0 this)
    this))

(defun TransactionResultEntity.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBean" 1 this (UserDbInitInfo.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_tableName) "vresults") nil)
        (jm_setTableName_1 this (JR.lexicalField this 'f_tableName))))
  this)

    
(unless (fboundp 'jm_remove_2) (cl-defgeneric jm_remove_2 (this p1 p2)))
(cl-defmethod jm_remove_2 ((this TransactionResultEntity) l_userName l_orderNumber)
  (let (l_whereHashMap)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_whereHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_whereHashMap (OrderData.jstatic_ID) l_orderNumber)
            (jm_put_2 l_whereHashMap (UserData.jstatic_USERNAME) l_userName)
            (JR.superCall (quote AbSqlBean) (function jm_deleteWhere_1) this l_whereHashMap)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this "remove")))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "remove" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_add_3) (cl-defgeneric jm_add_3 (this p1 p2 p3)))
(cl-defmethod jm_add_3 ((this TransactionResultEntity) l_userName l_orderNumber l_transactionResultInterface)
  (let (l_values l_calendar l_time)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_values (BasicArrayListD.jnew_0))
            (jm_add_1 l_values l_orderNumber)
            (jm_add_1 l_values l_userName)
            (jm_addAllList_1 l_values (jm_getValues_0 l_transactionResultInterface))
            (setf l_calendar (Calendar.jm_getInstance_0))
            (setf l_time (jm_toString_0 (jm_getTimeInMillis_0 l_calendar)))
            (jm_add_1 l_values l_time)
            (jm_add_1 l_values l_time)
            (JR.superCall (quote AbSqlBean) (function jm_insert_1) this l_values)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this "add")))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "add" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getTransactionResultInterface_1) (cl-defgeneric jm_getTransactionResultInterface_1 (this p1)))
(cl-defmethod jm_getTransactionResultInterface_1 ((this TransactionResultEntity) l_orderNumber)
  (let (l_resultHashMap l_updateKeyAndValue l_transactionResult)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_resultHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (setf l_updateKeyAndValue (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_updateKeyAndValue (OrderData.jstatic_ID) l_orderNumber)
            (setf l_resultHashMap (JR.superCall (quote AbSqlBean) (function jm_getRow_1) this l_updateKeyAndValue))
            (if (not (null l_resultHashMap))
                (progn
                (setf l_transactionResult (TransactionResult.jnew_1 l_resultHashMap))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this "getTransactionResultInterface")))
                (cl-return-from jreturn l_transactionResult))
                (progn
                (cl-return-from jreturn nil)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "getTransactionResultInterface" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_createTableStatement_0) (cl-defgeneric jm_createTableStatement_0 (this)))
(cl-defmethod jm_createTableStatement_0 ((this TransactionResultEntity))
  (let (l_paymentTransactionKeysFactory l_stringBuffer)
    (cl-block jreturn
        (setf l_paymentTransactionKeysFactory (PaymentTransactionKeysFactory.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CREATE_TABLE)) (JR.lexicalField this 'f_tableName)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_START)) (OrderData.jstatic_ID)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (UserData.jstatic_USERNAME)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringBuffer (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_RESULT))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_INT_NOT_NULL)) (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_PNREF))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_TWELVE_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringBuffer (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_RESPMSG))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL)) (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_AUTHCODE))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_SIX_CHAR_COLUMN_NOT_NULL)) (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_AVSADDR))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_ONE_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringBuffer (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_AVSZIP))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_ONE_CHAR_COLUMN_NOT_NULL)) (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_ORIGRESULT))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_STATUS))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 (jm_append_1 l_stringBuffer (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_FRAUDCODE))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_TWO_INT_NOT_NULL))
        (jm_append_1 (jm_append_1 l_stringBuffer (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_FRAUDMSG))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_INT_NOT_NULL))
        (jm_append_1 (jm_append_1 l_stringBuffer (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_ERRCODE))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_INT_NOT_NULL))
        (jm_append_1 (jm_append_1 l_stringBuffer (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_SCORE))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_THREE_INT_NOT_NULL))
        (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringBuffer (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_REASON1))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_FOUR_INT_NOT_NULL)) (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_REASON2))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_FOUR_INT_NOT_NULL)) (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_REASON3)))
        (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_FOUR_INT_NOT_NULL)) (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_EXCEPTION1))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_FOUR_INT_NOT_NULL)) (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_EXCEPTION2))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_FOUR_INT_NOT_NULL)) (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_EXCEPTION3))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_FOUR_INT_NOT_NULL)) (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_EXCEPTION4))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_FOUR_INT_NOT_NULL)) (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_EXCEPTION5))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_FOUR_INT_NOT_NULL)) (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_EXCEPTION6))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_FOUR_INT_NOT_NULL)) (JR.toString (slot-value l_paymentTransactionKeysFactory 'f_EXCEPTION7))) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_FOUR_INT_NOT_NULL)) (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_PRIMARY_KEY)) (OrderData.jstatic_ID)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_END))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_createTable_0) (cl-defgeneric jm_createTable_0 (this)))
(cl-defmethod jm_createTable_0 ((this TransactionResultEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_createTable_1) this (jm_createTableStatement_0 this))))))

    
(unless (fboundp 'jm_dropTable_0) (cl-defgeneric jm_dropTable_0 (this)))
(cl-defmethod jm_dropTable_0 ((this TransactionResultEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_dropTable_0) this)))))
(JR.inheritStatics "TransactionResultEntity" "AbSqlBean")
(JR.inheritStatics "TransactionResultEntity" "TransactionResultEntityInterface")


(JR.classPackage "TransactionResultEntity" "org.allbinary.data.tables.user.commerce.money.payment.transaction")

