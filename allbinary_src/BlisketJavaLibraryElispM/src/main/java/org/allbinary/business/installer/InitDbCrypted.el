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

;Warning you must have sql root access
(defclass InitDbCrypted (AbDatabaseManagement)
  ((f_logUtil :initform nil)
   (f_userDbInitInfo :initform nil)
   (f_inventoryDbInitInfo :initform nil)
   (f_historyDbInitInfo :initform nil)
   (f_staticpagesDbInitInfo :initform nil)
   (f_logDbInitInfo :initform nil)
   (f_SQL_FILE :initform nil)))

    
(defun InitDbCrypted.jnew_1 (l_databaseConnectionInfoInterface)
  (let ((this (make-instance 'InitDbCrypted)))
    (InitDbCrypted.jinit_1 this l_databaseConnectionInfoInterface)
    this))

(defun InitDbCrypted.jinit_1 (this l_databaseConnectionInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbDatabaseManagement" 1 this l_databaseConnectionInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    (setf (slot-value this 'f_SQL_FILE) "initWeblisket.sql") nil)))
  this)

    
(unless (fboundp 'jm_addUsers_0) (cl-defgeneric jm_addUsers_0 (this)))
(cl-defmethod jm_addUsers_0 ((this InitDbCrypted))
  (let (l_CUSTOMERDB l_CUSTOMERDBUSER l_CUSTOMERDBPASSWORD l_INVENTORYDB l_INVENTORYDBUSER l_INVENTORYDBPASSWORD l_HISTORYDB l_HISTORYDBUSER l_HISTORYDBPASSWORD l_STATICPAGESDB l_STATICPAGESDBUSER l_STATICPAGESDBPASSWORD l_LOGDB l_LOGDBUSER l_LOGDBPASSWORD)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (JR.lexicalField this 'f_METHOD_ADD_USERS))
            (setf (JR.lexicalField this 'f_userDbInitInfo) (UserDbInitInfo.jnew_0))
            (setf (JR.lexicalField this 'f_inventoryDbInitInfo) (InventoryDbInitInfo.jnew_0))
            (setf (JR.lexicalField this 'f_historyDbInitInfo) (HistoryDbInitInfo.jnew_0))
            (setf (JR.lexicalField this 'f_staticpagesDbInitInfo) (StaticPagesDbInitInfo.jnew_0))
            (setf (JR.lexicalField this 'f_logDbInitInfo) (LogDbInitInfo.jnew_0))
            (setf l_CUSTOMERDB (jm_getName_0 (JR.lexicalField this 'f_userDbInitInfo)))
            (setf l_CUSTOMERDBUSER (jm_getUserName_0 (JR.lexicalField this 'f_userDbInitInfo)))
            (setf l_CUSTOMERDBPASSWORD (jm_getPassword_0 (JR.lexicalField this 'f_userDbInitInfo)))
            (if (not (jm_addDbUser_3 this l_CUSTOMERDB l_CUSTOMERDBUSER l_CUSTOMERDBPASSWORD))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_UNABLE_TO_CREATE_USER)) l_CUSTOMERDBUSER) this (JR.lexicalField this 'f_METHOD_ADD_USERS))
                (cl-return-from jreturn nil)))
            (setf l_INVENTORYDB (jm_getName_0 (JR.lexicalField this 'f_inventoryDbInitInfo)))
            (setf l_INVENTORYDBUSER (jm_getUserName_0 (JR.lexicalField this 'f_inventoryDbInitInfo)))
            (setf l_INVENTORYDBPASSWORD (jm_getPassword_0 (JR.lexicalField this 'f_inventoryDbInitInfo)))
            (if (not (jm_addDbUser_3 this l_INVENTORYDB l_INVENTORYDBUSER l_INVENTORYDBPASSWORD))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_UNABLE_TO_CREATE_USER)) l_INVENTORYDBUSER) this (JR.lexicalField this 'f_METHOD_ADD_USERS))
                (cl-return-from jreturn nil)))
            (setf l_HISTORYDB (jm_getName_0 (JR.lexicalField this 'f_historyDbInitInfo)))
            (setf l_HISTORYDBUSER (jm_getUserName_0 (JR.lexicalField this 'f_historyDbInitInfo)))
            (setf l_HISTORYDBPASSWORD (jm_getPassword_0 (JR.lexicalField this 'f_historyDbInitInfo)))
            (if (not (jm_addDbUser_3 this l_HISTORYDB l_HISTORYDBUSER l_HISTORYDBPASSWORD))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_UNABLE_TO_CREATE_USER)) l_HISTORYDBUSER) this (JR.lexicalField this 'f_METHOD_ADD_USERS))
                (cl-return-from jreturn nil)))
            (setf l_STATICPAGESDB (jm_getName_0 (JR.lexicalField this 'f_staticpagesDbInitInfo)))
            (setf l_STATICPAGESDBUSER (jm_getUserName_0 (JR.lexicalField this 'f_staticpagesDbInitInfo)))
            (setf l_STATICPAGESDBPASSWORD (jm_getPassword_0 (JR.lexicalField this 'f_staticpagesDbInitInfo)))
            (if (not (jm_addDbUser_3 this l_STATICPAGESDB l_STATICPAGESDBUSER l_STATICPAGESDBPASSWORD))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_UNABLE_TO_CREATE_USER)) l_STATICPAGESDBUSER) this (JR.lexicalField this 'f_METHOD_ADD_USERS))
                (cl-return-from jreturn nil)))
            (setf l_LOGDB (jm_getName_0 (JR.lexicalField this 'f_logDbInitInfo)))
            (setf l_LOGDBUSER (jm_getUserName_0 (JR.lexicalField this 'f_logDbInitInfo)))
            (setf l_LOGDBPASSWORD (jm_getPassword_0 (JR.lexicalField this 'f_logDbInitInfo)))
            (if (not (jm_addDbUser_3 this l_LOGDB l_LOGDBUSER l_LOGDBPASSWORD))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_UNABLE_TO_CREATE_USER)) l_LOGDBUSER) this (JR.lexicalField this 'f_METHOD_ADD_USERS))
                (cl-return-from jreturn nil)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (JR.lexicalField this 'f_METHOD_ADD_USERS))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (JR.lexicalField this 'f_METHOD_ADD_USERS) l_e)
            (cl-return-from jreturn t))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addDatabases_0) (cl-defgeneric jm_addDatabases_0 (this)))
(cl-defmethod jm_addDatabases_0 ((this InitDbCrypted))
  (let (l_CUSTOMERDB l_INVENTORYDB l_HISTORYDB l_STATICPAGESDB l_LOGDB l_file l_idOutData)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (JR.lexicalField this 'f_METHOD_ADD_DATABASES))
            (setf (JR.lexicalField this 'f_userDbInitInfo) (UserDbInitInfo.jnew_0))
            (setf (JR.lexicalField this 'f_inventoryDbInitInfo) (InventoryDbInitInfo.jnew_0))
            (setf (JR.lexicalField this 'f_historyDbInitInfo) (HistoryDbInitInfo.jnew_0))
            (setf (JR.lexicalField this 'f_staticpagesDbInitInfo) (StaticPagesDbInitInfo.jnew_0))
            (setf (JR.lexicalField this 'f_logDbInitInfo) (LogDbInitInfo.jnew_0))
            (setf l_CUSTOMERDB (jm_getName_0 (JR.lexicalField this 'f_userDbInitInfo)))
            (if (not (jm_addDb_1 this l_CUSTOMERDB))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_UNABLE_TO_CREATE_DATABASE)) l_CUSTOMERDB) this (JR.lexicalField this 'f_METHOD_ADD_DATABASES))
                (cl-return-from jreturn nil)))
            (setf l_INVENTORYDB (jm_getName_0 (JR.lexicalField this 'f_inventoryDbInitInfo)))
            (if (not (jm_addDb_1 this l_INVENTORYDB))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_UNABLE_TO_CREATE_DATABASE)) l_INVENTORYDB) this (JR.lexicalField this 'f_METHOD_ADD_DATABASES))
                (cl-return-from jreturn nil)))
            (setf l_HISTORYDB (jm_getName_0 (JR.lexicalField this 'f_historyDbInitInfo)))
            (if (not (jm_addDb_1 this l_HISTORYDB))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_UNABLE_TO_CREATE_DATABASE)) l_HISTORYDB) this (JR.lexicalField this 'f_METHOD_ADD_DATABASES))
                (cl-return-from jreturn nil)))
            (setf l_STATICPAGESDB (jm_getName_0 (JR.lexicalField this 'f_staticpagesDbInitInfo)))
            (if (not (jm_addDb_1 this l_STATICPAGESDB))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_UNABLE_TO_CREATE_DATABASE)) l_STATICPAGESDB) this (JR.lexicalField this 'f_METHOD_ADD_DATABASES))
                (cl-return-from jreturn nil)))
            (setf l_LOGDB (jm_getName_0 (JR.lexicalField this 'f_logDbInitInfo)))
            (if (not (jm_addDb_1 this l_LOGDB))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_UNABLE_TO_CREATE_DATABASE)) l_LOGDB) this (JR.lexicalField this 'f_METHOD_ADD_DATABASES))
                (cl-return-from jreturn nil)))
            (setf l_file (jm_getInstance_1 (FileFactory.jm_getInstance_0) (JR.lexicalField this 'f_SQL_FILE)))
            (jm_createNewFile_0 l_file)
            (setf l_idOutData (jm_getInstanceForAbFile_1 (DataOutputStreamFactory.jm_getInstance_0) l_file))
            (jm_writeBytes_1 l_idOutData (JR.toString (JR.lexicalField this 'f_sqlCommandLog)))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (JR.lexicalField this 'f_METHOD_ADD_DATABASES) l_e)
            (cl-return-from jreturn t))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addTables_0) (cl-defgeneric jm_addTables_0 (this)))
(cl-defmethod jm_addTables_0 ((this InitDbCrypted))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (JR.lexicalField this 'f_METHOD_ADD_TABLES))
            (jm_append_1 l_stringBuffer (jm_createTable_0 (UserEntityFactory.jm_getInstance_0)))
            (jm_append_1 l_stringBuffer (jm_createTable_0 (jm_getStoreFrontsEntityInstance_0 (StoreFrontsEntityFactory.jm_getInstance_0))))
            (jm_append_1 l_stringBuffer (jm_createTable_0 (jm_getInstance_1 (BillingAddressesEntityFactory.jm_getInstance_0) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))))
            (jm_append_1 l_stringBuffer (jm_createTable_0 (jm_getInstance_1 (ShippingAddressesEntityFactory.jm_getInstance_0) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))))
            (jm_append_1 l_stringBuffer (jm_createTable_0 (jm_getPaymentEntityInstance_0 (PaymentEntityFactory.jm_getInstance_0))))
            (jm_append_1 l_stringBuffer (jm_createTable_0 (jm_getQuoteRequestEntityInstance_0 (QuoteRequestEntityFactory.jm_getInstance_0))))
            (jm_append_1 l_stringBuffer (jm_createTable_0 (OrderHistoryEntityFactory.jm_getInstance_0)))
            (jm_append_1 l_stringBuffer (jm_createTable_0 (OrderItemsEntityFactory.jm_getInstance_0)))
            (jm_append_1 l_stringBuffer (jm_createTable_0 (jm_getTransactionEntityInstance_0 (TransactionEntityFactory.jm_getInstance_0))))
            (jm_append_1 l_stringBuffer (jm_createTable_0 (jm_getTransactionResultEntityInstance_0 (TransactionResultEntityFactory.jm_getInstance_0))))
            (jm_append_1 l_stringBuffer (jm_createTable_0 (PaymentGatewayEntityFactory.jm_getInstance_0)))
            (jm_append_1 l_stringBuffer (jm_createTable_0 (jm_getInventoryEntityInstance_0 (InventoryEntityFactory.jm_getInstance_0))))
            (jm_append_1 l_stringBuffer (jm_createTable_0 (InitInfoEntity.jnew_0)))
            (jm_append_1 l_stringBuffer (jm_createTable_0 (jm_getLogTableEntityInstance_0 (LogTableEntityFactory.jm_getInstance_0))))
            (jm_append_1 l_stringBuffer (jm_createTable_0 (jm_getStaticPagesEntityInstance_0 (StaticPagesEntityFactory.jm_getInstance_0))))
            (jm_append_1 l_stringBuffer (jm_createTable_0 (TransformInfoEntityBuilder.jm_getInstance_0)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_ADD_TABLES_RESULTS_LABEL)) (jm_toString_0 l_stringBuffer)) this (JR.lexicalField this 'f_METHOD_ADD_TABLES))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (JR.lexicalField this 'f_METHOD_ADD_TABLES) l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "InitDbCrypted" "AbDatabaseManagement")


(JR.classPackage "InitDbCrypted" "org.allbinary.business.installer")

