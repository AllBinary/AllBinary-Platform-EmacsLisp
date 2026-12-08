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
;;;; package org.allbinary.data.tables.workflow

(defclass WorkFlowEntity (AbSqlBean)
  ((f_logUtil :initform nil)
   (f_abeClientInformation :initform nil)
   (f_tableName :initform nil)
   (f_METHOD_GET :initform nil)
   (f_METHOD_UPDATE :initform nil)))

(JR.registerInterfaces (quote WorkFlowEntity) (quote (WorkFlowEntityInterface )))

    
(defun WorkFlowEntity.jnew_0 ()
  (let ((this (make-instance 'WorkFlowEntity)))
    (WorkFlowEntity.jinit_0 this)
    this))

(defun WorkFlowEntity.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBean" 1 this (UserDbInitInfo.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    (setf (slot-value this 'f_tableName) "workflows")
    (setf (slot-value this 'f_METHOD_GET) "get()")
    (setf (slot-value this 'f_METHOD_UPDATE) "update") nil)
        (jm_setTableName_1 this (JR.lexicalField this 'f_tableName))))
  this)

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this WorkFlowEntity) l_values)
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

    
(unless (fboundp 'jm_delete_2) (cl-defgeneric jm_delete_2 (this p1 p2)))
(cl-defmethod jm_delete_2 ((this WorkFlowEntity) l_name l_storeName)
  (let (l_keysAndValues)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_keysAndValues (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_keysAndValues (slot-value (WorkFlowData.jm_getInstance_0) 'f_NAME) l_name)
            (jm_put_2 l_keysAndValues (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) l_storeName)
            (JR.superCall (quote AbSqlBean) (function jm_deleteWhere_1) this l_keysAndValues)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_delete))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_delete) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_get_2) (cl-defgeneric jm_get_2 (this p1 p2)))
(cl-defmethod jm_get_2 ((this WorkFlowEntity) l_name l_storeName)
  (let (l_keysAndValues l_hashMap)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_keysAndValues (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_keysAndValues (slot-value (WorkFlowData.jm_getInstance_0) 'f_NAME) l_name)
            (jm_put_2 l_keysAndValues (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) l_storeName)
            (setf l_hashMap (JR.superCall (quote AbSqlBean) (function jm_getRow_1) this l_keysAndValues))
            (cl-return-from jreturn (jm_getInstance_2 (DbWorkFlowFactory.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) l_hashMap))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (JR.lexicalField this 'f_METHOD_GET) l_e)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (JR.lexicalField this 'f_METHOD_GET) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this WorkFlowEntity) l_storeName)
  (let (l_workFlowsVector l_keysAndValues l_hashMapVector l_size l_workFlowHashMap l_i)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_workFlowsVector (BasicArrayListD.jnew_0))
            (setf l_keysAndValues (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_keysAndValues (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) l_storeName)
            (setf l_hashMapVector (JR.superCall (quote AbSqlBean) (function jm_getRows_1) this l_keysAndValues))
            (setf l_size (jm_size_0 l_hashMapVector))
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i l_size)
                    (cl-block jcontinue
                (setf l_workFlowHashMap (jm_get_1 l_hashMapVector l_i))
                (if (not (null l_workFlowHashMap))
                    (progn
                    (jm_add_1 l_workFlowsVector (jm_getInstance_2 (DbWorkFlowFactory.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) l_workFlowHashMap)))))
                    (setf l_i (JR.i32 (+ l_i 1))))))
            (cl-return-from jreturn l_workFlowsVector)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (JR.lexicalField this 'f_METHOD_GET) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this WorkFlowEntity) l_updatedValues)
  (let (l_wherekeysAndValues)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_wherekeysAndValues (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_wherekeysAndValues (slot-value (WorkFlowData.jm_getInstance_0) 'f_NAME) (jm_get_1 l_updatedValues (slot-value (WorkFlowData.jm_getInstance_0) 'f_NAME)))
            (jm_put_2 l_wherekeysAndValues (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) (jm_get_1 l_updatedValues (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)))
            (JR.superCall (quote AbSqlBean) (function jm_updateWhere_2) this l_wherekeysAndValues l_updatedValues)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (JR.lexicalField this 'f_METHOD_UPDATE) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_createTableStatement_0) (cl-defgeneric jm_createTableStatement_0 (this)))
(cl-defmethod jm_createTableStatement_0 ((this WorkFlowEntity))
  (let (l_workFlowData l_stringBuffer)
    (cl-block jreturn
        (setf l_workFlowData (WorkFlowData.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CREATE_TABLE)) (JR.lexicalField this 'f_tableName)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_START)) (slot-value l_workFlowData 'f_NAME)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (DynamicObjectData.jstatic_NAME)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (slot-value l_workFlowData 'f_DATA)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL)) (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_PRIMARY_KEY)) (slot-value l_workFlowData 'f_NAME)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_END))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_createTable_0) (cl-defgeneric jm_createTable_0 (this)))
(cl-defmethod jm_createTable_0 ((this WorkFlowEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_createTable_1) this (jm_createTableStatement_0 this))))))

    
(unless (fboundp 'jm_dropTable_0) (cl-defgeneric jm_dropTable_0 (this)))
(cl-defmethod jm_dropTable_0 ((this WorkFlowEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_dropTable_0) this)))))
(JR.inheritStatics "WorkFlowEntity" "AbSqlBean")
(JR.inheritStatics "WorkFlowEntity" "WorkFlowEntityInterface")


(JR.classPackage "WorkFlowEntity" "org.allbinary.data.tables.workflow")

