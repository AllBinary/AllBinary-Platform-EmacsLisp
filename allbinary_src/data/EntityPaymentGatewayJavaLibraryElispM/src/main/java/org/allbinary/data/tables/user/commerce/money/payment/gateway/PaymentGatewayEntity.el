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
;;;; package org.allbinary.data.tables.user.commerce.money.payment.gateway

(defclass PaymentGatewayEntity (AbSqlBean)
  ((f_logUtil :initform nil)
   (f_tableName :initform nil)))

(JR.registerInterfaces (quote PaymentGatewayEntity) (quote (PaymentGatewayEntityInterface )))

    
(defun PaymentGatewayEntity.jnew_0 ()
  (let ((this (make-instance 'PaymentGatewayEntity)))
    (PaymentGatewayEntity.jinit_0 this)
    this))

(defun PaymentGatewayEntity.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBean" 1 this (UserDbInitInfo.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_tableName) "paymentgateways") nil)
        (jm_setTableName_1 this (JR.lexicalField this 'f_tableName))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this PaymentGatewayEntity) l_paymentGatewayInterface)
  (let (l_vector l_calendar l_time)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "add")))
            (setf l_vector (BasicArrayListD.jnew_0))
            (jm_add_1 l_vector (jm_getNext_0 (PaymentGatewayIdGenerator.jnew_0)))
            (jm_addAllList_1 l_vector (jm_toVector_0 (PaymentGatewayEncryptedMapping.jnew_1 l_paymentGatewayInterface)))
            (setf l_calendar (Calendar.jm_getInstance_0))
            (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
            (jm_add_1 l_vector l_time)
            (jm_add_1 l_vector l_time)
            (JR.superCall (quote AbSqlBean) (function jm_insert_1) this l_vector)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this "add")))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "add" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this PaymentGatewayEntity) l_paymentGatewayInterface)
  (let (l_calendar l_time l_whereKeyValuePairs l_updateHashMap)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_calendar (Calendar.jm_getInstance_0))
            (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
            (jm_setLastModified_1 l_paymentGatewayInterface l_time)
            (setf l_whereKeyValuePairs (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_whereKeyValuePairs (JR.toString (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)) (jm_getStoreName_0 l_paymentGatewayInterface))
            (jm_put_2 l_whereKeyValuePairs (JR.toString (PaymentGatewayData.jstatic_NAME)) (jm_getName_0 l_paymentGatewayInterface))
            (if (not (null (jm_get_1 l_whereKeyValuePairs (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED))))
                (progn
                (JR.throw (JR.newException "Exception" "Don't update TimeCreated for update"))))
            (setf l_updateHashMap (jm_toHashMap_0 (PaymentGatewayEncryptedMapping.jnew_1 l_paymentGatewayInterface)))
            (JR.superCall (quote AbSqlBean) (function jm_updateWhere_2) this l_whereKeyValuePairs l_updateHashMap)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this "update")))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "update" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getPaymentGatewayInterface_2) (cl-defgeneric jm_getPaymentGatewayInterface_2 (this p1 p2)))
(cl-defmethod jm_getPaymentGatewayInterface_2 ((this PaymentGatewayEntity) l_storeName l_paymentType)
  (let (l_paymentGatewayHashMap l_whereKeyAndValue l_userName l_password l_special1 l_special2 l_special3 l_special4 l_special5 l_special6 l_special7 l_special8 l_special9 l_superCrypt l_paymentGatewayInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_paymentGatewayHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (setf l_whereKeyAndValue (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_whereKeyAndValue (JR.toString (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)) l_storeName)
            (jm_put_2 l_whereKeyAndValue (JR.toString (PaymentGatewayData.jstatic_NAME)) (jm_getName_0 l_paymentType))
            (setf l_paymentGatewayHashMap (JR.superCall (quote AbSqlBean) (function jm_getRow_1) this l_whereKeyAndValue))
            (if (not (null l_paymentGatewayHashMap))
                (progn
                (setf l_userName (jm_get_1 l_paymentGatewayHashMap (JR.toString (UserData.jstatic_USERNAME))))
                (setf l_password (jm_get_1 l_paymentGatewayHashMap (JR.toString (UserData.jstatic_PASSWORD))))
                (setf l_special1 (jm_get_1 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL1))))
                (setf l_special2 (jm_get_1 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL2))))
                (setf l_special3 (jm_get_1 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL3))))
                (setf l_special4 (jm_get_1 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL4))))
                (setf l_special5 (jm_get_1 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL5))))
                (setf l_special6 (jm_get_1 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL6))))
                (setf l_special7 (jm_get_1 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL7))))
                (setf l_special8 (jm_get_1 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL8))))
                (setf l_special9 (jm_get_1 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL9))))
                (setf l_superCrypt (SuperCrypt.jnew_1 (PaymentGatewayData.jstatic_CRYPTNUM)))
                (jm_put_2 l_paymentGatewayHashMap (JR.toString (UserData.jstatic_USERNAME)) (jm_decrypt_1 l_superCrypt l_userName))
                (jm_put_2 l_paymentGatewayHashMap (JR.toString (UserData.jstatic_PASSWORD)) (jm_decrypt_1 l_superCrypt l_password))
                (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL1)) (jm_decrypt_1 l_superCrypt l_special1))
                (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL2)) (jm_decrypt_1 l_superCrypt l_special2))
                (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL3)) (jm_decrypt_1 l_superCrypt l_special3))
                (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL4)) (jm_decrypt_1 l_superCrypt l_special4))
                (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL5)) (jm_decrypt_1 l_superCrypt l_special5))
                (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL6)) (jm_decrypt_1 l_superCrypt l_special6))
                (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL7)) (jm_decrypt_1 l_superCrypt l_special7))
                (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL8)) (jm_decrypt_1 l_superCrypt l_special8))
                (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL9)) (jm_decrypt_1 l_superCrypt l_special9))
                (setf l_paymentGatewayInterface (jm_getInstance_1 (PaymentGatewayInterfaceFactory.jnew_0) l_paymentGatewayHashMap))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this "getPaymentGatewayInterface()")))
                (cl-return-from jreturn l_paymentGatewayInterface))
                (progn
                (cl-return-from jreturn (jm_getInstance_1 (PaymentGatewayInterfaceFactory.jnew_0) l_paymentType))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat "Command Failed for paymentType: " (jm_getName_0 l_paymentType)) this "getPaymentGatewayInterface" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_findPaymentTypeVectorByStore_1) (cl-defgeneric jm_findPaymentTypeVectorByStore_1 (this p1)))
(cl-defmethod jm_findPaymentTypeVectorByStore_1 ((this PaymentGatewayEntity) l_storeName)
  (let (l_paymentGatewayNameVector l_paymentGatewayVector l_size l_paymentTypeString l_paymentType l_i)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_paymentGatewayNameVector (BasicArrayListD.jnew_0))
            (setf l_paymentGatewayNameVector (JR.superCall (quote AbSqlBean) (function jm_getColumnWhere_3) this (JR.toString (PaymentGatewayData.jstatic_NAME)) (JR.toString (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)) l_storeName))
            (if (not (null l_paymentGatewayNameVector))
                (progn
                (setf l_paymentGatewayVector (BasicArrayListD.jnew_0))
                (setf l_size (jm_size_0 l_paymentGatewayNameVector))
                (progn
                    (setf l_i 0)
                    (cl-block jbreak (while (< l_i l_size)
                        (cl-block jcontinue
                    (setf l_paymentTypeString (jm_get_1 l_paymentGatewayNameVector l_i))
                    (setf l_paymentType (jm_get_1 (BasicPaymentTypeUtil.jm_getInstance_0) l_paymentTypeString))
                    (jm_add_1 l_paymentGatewayVector l_paymentType))
                        (setf l_i (JR.i32 (+ l_i 1))))))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this "findPaymentTypeVectorByStore()")))
                (cl-return-from jreturn l_paymentGatewayVector))
                (progn
                (cl-return-from jreturn (BasicArrayListD.jnew_0))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "findPaymentTypeVectorByStore" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_remove_2) (cl-defgeneric jm_remove_2 (this p1 p2)))
(cl-defmethod jm_remove_2 ((this PaymentGatewayEntity) l_storeName l_paymentType)
  (let (l_whereHashMap)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_whereHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_whereHashMap (JR.toString (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)) l_storeName)
            (jm_put_2 l_whereHashMap (JR.toString (PaymentGatewayData.jstatic_NAME)) (jm_getName_0 l_paymentType))
            (JR.superCall (quote AbSqlBean) (function jm_deleteWhere_1) this l_whereHashMap)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this "remove")))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "remove" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_createTableStatement_0) (cl-defgeneric jm_createTableStatement_0 (this)))
(cl-defmethod jm_createTableStatement_0 ((this PaymentGatewayEntity))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CREATE_TABLE))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_tableName))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_START))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_ID)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (EntryData.jm_getInstance_0) 'f_ENABLE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_NAME)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (PaymentData.jstatic_METHOD))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_MODE)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_TESTPROTOCOL)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_TESTSERVER)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_TESTPORT)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_TESTPATH)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_SERVERPROTOCOL)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_SERVER)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_SERVERPORT)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_SERVERPATH)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (UserData.jstatic_USERNAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (UserData.jstatic_PASSWORD))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_TIMEOUT)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_PROXYPROTOCOL)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_PROXYSERVER)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_PROXYPORT)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_PROXYPATH)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_PROXYUSERNAME)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_PROXYPASSWORD)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_PROXYTIMEOUT)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_SPECIAL1)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_SPECIAL2)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_SPECIAL3)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_SPECIAL4)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_SPECIAL5)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_SPECIAL6)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_SPECIAL7)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_SPECIAL8)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_SPECIAL9)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_PRIMARY_KEY))
        (jm_append_1 l_stringBuffer (JR.toString (PaymentGatewayData.jstatic_ID)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_END))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_createTable_0) (cl-defgeneric jm_createTable_0 (this)))
(cl-defmethod jm_createTable_0 ((this PaymentGatewayEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_createTable_1) this (jm_createTableStatement_0 this))))))

    
(unless (fboundp 'jm_dropTable_0) (cl-defgeneric jm_dropTable_0 (this)))
(cl-defmethod jm_dropTable_0 ((this PaymentGatewayEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_dropTable_0) this)))))
(JR.inheritStatics "PaymentGatewayEntity" "AbSqlBean")
(JR.inheritStatics "PaymentGatewayEntity" "PaymentGatewayEntityInterface")


(JR.classPackage "PaymentGatewayEntity" "org.allbinary.data.tables.user.commerce.money.payment.gateway")

