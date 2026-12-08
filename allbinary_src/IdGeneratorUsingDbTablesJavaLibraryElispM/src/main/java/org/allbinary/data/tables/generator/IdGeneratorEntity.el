;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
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
;;;; package org.allbinary.data.tables.generator

(defclass IdGeneratorEntity (AbSqlBean)
  ((f_logUtil :initform nil)
   (f_tableName :initform nil)
   (f_tableData :initform nil)
   (f_NAME :initform nil)
   (f_VALUE :initform nil)))

(JR.registerInterfaces (quote IdGeneratorEntity) (quote (IdGeneratorEntityInterface )))

    
(defun IdGeneratorEntity.jnew_0 ()
  (let ((this (make-instance 'IdGeneratorEntity)))
    (IdGeneratorEntity.jinit_0 this)
    this))

(defun IdGeneratorEntity.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBean" 1 this (UserDbInitInfo.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_tableName) "idgenerator")
    
    (setf (slot-value this 'f_NAME) "NAME")
    (setf (slot-value this 'f_VALUE) "VALUE") nil)
        (setf (JR.lexicalField this 'f_tableData) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CREATE_TABLE)) (JR.lexicalField this 'f_tableName)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_START)) (JR.lexicalField this 'f_NAME)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (JR.lexicalField this 'f_VALUE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_PRIMARY_KEY)) (JR.lexicalField this 'f_NAME)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_END))))
        (JR.superCall (quote AbSqlBean) (function jm_setTableName_1) this (JR.lexicalField this 'f_tableName))))
  this)

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this IdGeneratorEntity) l_name)
  (let (l_keysAndValues l_hashMap l_value)
    (cl-block jreturn
        (setf l_keysAndValues (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_keysAndValues (JR.lexicalField this 'f_NAME) l_name)
        (setf l_hashMap (JR.superCall (quote AbSqlBean) (function jm_getRow_1) this l_keysAndValues))
        (if (/= (JR.compareTo (jm_get_1 l_hashMap (JR.lexicalField this 'f_NAME)) l_name) 0)
            (progn
            (JR.throw (JR.newException "Exception" "results do not match"))))
        (setf l_value (jm_get_1 l_hashMap (JR.lexicalField this 'f_VALUE)))
        (cl-return-from jreturn (Long.jm_parseLong_1 l_value)))))

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this IdGeneratorEntity) l_values)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.superCall (quote AbSqlBean) (function jm_insert_1) this l_values)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this (JR.lexicalField this 'f_INSERT))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (JR.lexicalField this 'f_INSERT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_delete_1) (cl-defgeneric jm_delete_1 (this p1)))
(cl-defmethod jm_delete_1 ((this IdGeneratorEntity) l_value)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.superCall (quote AbSqlBean) (function jm_deleteWhere_2) this (JR.lexicalField this 'f_NAME) l_value)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_delete))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_delete) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this IdGeneratorEntity) l_name l_value)
  (let (l_map)
    (cl-block jreturn
        (setf l_map (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_map (JR.lexicalField this 'f_NAME) l_name)
        (jm_put_2 l_map (JR.lexicalField this 'f_VALUE) (jm_toString_0 l_value))
        (jm_update_1 this l_map))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this IdGeneratorEntity) l_hashMap)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AbSqlBean) (function jm_updateWhere_3) this (JR.lexicalField this 'f_NAME) (jm_get_1 l_hashMap (JR.lexicalField this 'f_NAME)) l_hashMap))))

    
(unless (fboundp 'jm_createTable_0) (cl-defgeneric jm_createTable_0 (this)))
(cl-defmethod jm_createTable_0 ((this IdGeneratorEntity))
  (let (l_returnStr)
    (cl-block jreturn
        (setf l_returnStr (JR.superCall (quote AbSqlBean) (function jm_createTable_1) this (JR.lexicalField this 'f_tableData)))
        (cl-return-from jreturn l_returnStr))))

    
(unless (fboundp 'jm_dropTable_0) (cl-defgeneric jm_dropTable_0 (this)))
(cl-defmethod jm_dropTable_0 ((this IdGeneratorEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_dropTable_0) this)))))

    
(unless (fboundp 'jm_deleteWhere_2) (cl-defgeneric jm_deleteWhere_2 (this p1 p2)))
(cl-defmethod jm_deleteWhere_2 ((this IdGeneratorEntity) l_key l_value)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AbSqlBean) (function jm_deleteWhere_2) this l_key l_value))))
(JR.inheritStatics "IdGeneratorEntity" "AbSqlBean")
(JR.inheritStatics "IdGeneratorEntity" "IdGeneratorEntityInterface")


(JR.classPackage "IdGeneratorEntity" "org.allbinary.data.tables.generator")

