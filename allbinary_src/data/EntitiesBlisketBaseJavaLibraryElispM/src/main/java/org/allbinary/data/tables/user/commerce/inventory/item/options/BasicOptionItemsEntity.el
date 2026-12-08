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
;;;; package org.allbinary.data.tables.user.commerce.inventory.item.options

(defclass BasicOptionItemsEntity (AbSqlBean)
  ((f_logUtil :initform nil)
   (f_basicItemData :initform nil)
   (f_tableName :initform nil)))

(JR.registerInterfaces (quote BasicOptionItemsEntity) (quote (BasicOptionItemsEntityInterface )))

    
(defun BasicOptionItemsEntity.jnew_0 ()
  (let ((this (make-instance 'BasicOptionItemsEntity)))
    (BasicOptionItemsEntity.jinit_0 this)
    this))

(defun BasicOptionItemsEntity.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBean" 1 this (InventoryDbInitInfo.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
    (setf (slot-value this 'f_tableName) "basicoptionitems") nil)
        (jm_setTableName_1 this (JR.lexicalField this 'f_tableName))))
  this)

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this BasicOptionItemsEntity) l_values)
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

    
(unless (fboundp 'jm_delete_1) (cl-defgeneric jm_delete_1 (this p1)))
(cl-defmethod jm_delete_1 ((this BasicOptionItemsEntity) l_value)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.superCall (quote AbSqlBean) (function jm_deleteWhere_2) this (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID) l_value)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_delete))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_delete) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_createTableStatement_0) (cl-defgeneric jm_createTableStatement_0 (this)))
(cl-defmethod jm_createTableStatement_0 ((this BasicOptionItemsEntity))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CREATE_TABLE)) (JR.lexicalField this 'f_tableName)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_START)) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringBuffer (BasicOptionItemData.jstatic_OPTION_ONE_TITLE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (BasicOptionItemData.jstatic_DEFAULT_OPTION_ITEM)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (BasicOptionItemData.jstatic_DEFAULT_OPTION_VALUE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringBuffer (BasicOptionItemData.jstatic_OPTION_ONE_ONE_ITEM)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (BasicOptionItemData.jstatic_OPTION_ONE_ONE_VALUE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (BasicOptionItemData.jstatic_OPTION_ONE_TWO_ITEM)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (BasicOptionItemData.jstatic_OPTION_ONE_TWO_VALUE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (BasicOptionItemData.jstatic_OPTION_ONE_THREE_ITEM)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (BasicOptionItemData.jstatic_OPTION_ONE_THREE_VALUE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (BasicOptionItemData.jstatic_OPTION_ONE_FOUR_ITEM)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (BasicOptionItemData.jstatic_OPTION_ONE_FOUR_VALUE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (BasicOptionItemData.jstatic_OPTION_ONE_FIVE_ITEM)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (BasicOptionItemData.jstatic_OPTION_ONE_FIVE_VALUE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (BasicOptionItemData.jstatic_OPTION_ONE_SIX_ITEM)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (BasicOptionItemData.jstatic_OPTION_ONE_SIX_VALUE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (BasicOptionItemData.jstatic_OPTION_ONE_SEVEN_ITEM)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (BasicOptionItemData.jstatic_OPTION_ONE_SEVEN_VALUE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (BasicOptionItemData.jstatic_OPTION_ONE_EIGHT_ITEM)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (BasicOptionItemData.jstatic_OPTION_ONE_EIGHT_VALUE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (BasicOptionItemData.jstatic_OPTION_ONE_NINE_ITEM)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (BasicOptionItemData.jstatic_OPTION_ONE_NINE_VALUE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_PRIMARY_KEY)) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_END))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_createTable_0) (cl-defgeneric jm_createTable_0 (this)))
(cl-defmethod jm_createTable_0 ((this BasicOptionItemsEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_createTable_1) this (jm_createTableStatement_0 this))))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this BasicOptionItemsEntity) l_updatedValues)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AbSqlBean) (function jm_updateWhere_3) this (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID) (jm_get_1 l_updatedValues (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID)) l_updatedValues))))

    
(unless (fboundp 'jm_dropTable_0) (cl-defgeneric jm_dropTable_0 (this)))
(cl-defmethod jm_dropTable_0 ((this BasicOptionItemsEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_dropTable_0) this)))))
(JR.inheritStatics "BasicOptionItemsEntity" "AbSqlBean")
(JR.inheritStatics "BasicOptionItemsEntity" "BasicOptionItemsEntityInterface")


(JR.classPackage "BasicOptionItemsEntity" "org.allbinary.data.tables.user.commerce.inventory.item.options")

