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
;;;; package org.allbinary.data.tables.transform.info

(defclass TransformInfoEntity (AbSqlBean)
  ((f_logUtil :initform nil)
   (f_tableName :initform nil)
   (f_abeClientInformation :initform nil)
   (f_transformInfoFactoryInterface :initform nil)
   (f_transformInfoObjectConfigAndManipulatorFactoryInterface :initform nil)
   (f_transformInfoObjectConfigGeneratorFactoryInterface :initform nil)))

(JR.registerInterfaces (quote TransformInfoEntity) (quote (TransformInfoEntityInterface )))

    
(defun TransformInfoEntity.jnew_3 (l_transformInfoObjectConfigGeneratorFactoryInterface l_transformInfoObjectConfigAndManipulatorFactoryInterface l_transformInfoFactoryInterface)
  (let ((this (make-instance 'TransformInfoEntity)))
    (TransformInfoEntity.jinit_3 this l_transformInfoObjectConfigGeneratorFactoryInterface l_transformInfoObjectConfigAndManipulatorFactoryInterface l_transformInfoFactoryInterface)
    this))

(defun TransformInfoEntity.jinit_3 (this l_transformInfoObjectConfigGeneratorFactoryInterface l_transformInfoObjectConfigAndManipulatorFactoryInterface l_transformInfoFactoryInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBean" 1 this (UserDbInitInfo.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_tableName) "transforminfo")
    (setf (slot-value this 'f_abeClientInformation) (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
     nil)
        (jm_setTableName_1 this (JR.lexicalField this 'f_tableName))
        (setf (JR.lexicalField this 'f_transformInfoObjectConfigGeneratorFactoryInterface) l_transformInfoObjectConfigGeneratorFactoryInterface)
        (setf (JR.lexicalField this 'f_transformInfoObjectConfigAndManipulatorFactoryInterface) l_transformInfoObjectConfigAndManipulatorFactoryInterface)
        (setf (JR.lexicalField this 'f_transformInfoFactoryInterface) l_transformInfoFactoryInterface)))
  this)

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this TransformInfoEntity) l_values)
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
(cl-defmethod jm_delete_1 ((this TransformInfoEntity) l_value)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.superCall (quote AbSqlBean) (function jm_deleteWhere_2) this (slot-value (TransformInfoData.jm_getInstance_0) 'f_NAME) l_value)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SUCCESS) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_delete))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_delete) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_get_3) (cl-defgeneric jm_get_3 (this p1 p2 p3)))
(cl-defmethod jm_get_3 ((this TransformInfoEntity) l_name l_propertiesHashMap l_pageContext)
  (let (l_transformInfoData l_keysAndValues l_hashMap l_anyType l_string l_objectData)
    (cl-block jreturn
        (setf l_transformInfoData (TransformInfoData.jm_getInstance_0))
        (setf l_keysAndValues (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_keysAndValues (slot-value l_transformInfoData 'f_NAME) l_name)
        (setf l_hashMap (JR.superCall (quote AbSqlBean) (function jm_getRow_1) this l_keysAndValues))
        (if (not (null l_hashMap))
            (progn
            (setf l_anyType (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_OBJECTCONFIG)))
            (if (not (null l_anyType))
                (progn
                (setf l_string l_anyType)
                (jm_put_2 l_hashMap (slot-value l_transformInfoData 'f_OBJECTCONFIG) (JR.newString (Encoder.jm_decode_1 l_string)))))
            (setf l_objectData (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_DATA)))
            (if (not (null l_objectData))
                (progn
                (setf l_string l_objectData)
                (jm_put_2 l_hashMap (slot-value l_transformInfoData 'f_DATA) (JR.newString (Encoder.jm_decode_1 l_string)))))
            (cl-return-from jreturn (jm_getInstance_3 (JR.lexicalField this 'f_transformInfoFactoryInterface) l_hashMap l_propertiesHashMap l_pageContext)))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_getObjectConfigs_1) (cl-defgeneric jm_getObjectConfigs_1 (this p1)))
(cl-defmethod jm_getObjectConfigs_1 ((this TransformInfoEntity) l_storeName)
  (let (l_objectConfigVector l_objectConfigColumnVector l_size l_objectConfigString l_i)
    (cl-block jreturn
        (setf l_objectConfigVector (BasicArrayListD.jnew_0))
        (setf l_objectConfigColumnVector (jm_getColumnWhere_3 this (slot-value (TransformInfoData.jm_getInstance_0) 'f_OBJECTCONFIG) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) l_storeName))
        (setf l_size (jm_size_0 l_objectConfigColumnVector))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_objectConfigString (jm_get_1 l_objectConfigColumnVector l_i))
            (setf l_objectConfigString (JR.newString (Encoder.jm_decode_1 l_objectConfigString)))
            (jm_add_1 l_objectConfigVector (jm_getInstance_3 (JR.lexicalField this 'f_transformInfoObjectConfigAndManipulatorFactoryInterface) (JR.lexicalField this 'f_abeClientInformation) this (DomDocumentHelper.jm_create_1 l_objectConfigString))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_objectConfigVector))))

    
(unless (fboundp 'jm_getNames_1) (cl-defgeneric jm_getNames_1 (this p1)))
(cl-defmethod jm_getNames_1 ((this TransformInfoEntity) l_storeName)
  (let (l_viewNameVector l_columnVector l_size l_viewNameString l_i)
    (cl-block jreturn
        (setf l_viewNameVector (BasicArrayListD.jnew_0))
        (setf l_columnVector (jm_getColumnWhere_3 this (slot-value (TransformInfoData.jm_getInstance_0) 'f_NAME) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) l_storeName))
        (setf l_size (jm_size_0 l_columnVector))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_viewNameString (jm_get_1 l_columnVector l_i))
            (jm_add_1 l_viewNameVector l_viewNameString))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_viewNameVector))))

    
(unless (fboundp 'jm_createTableStatement_0) (cl-defgeneric jm_createTableStatement_0 (this)))
(cl-defmethod jm_createTableStatement_0 ((this TransformInfoEntity))
  (let (l_transformInfoData l_stringBuffer)
    (cl-block jreturn
        (setf l_transformInfoData (TransformInfoData.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CREATE_TABLE))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_tableName))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_START))
        (jm_append_1 l_stringBuffer (slot-value l_transformInfoData 'f_NAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_transformInfoData 'f_OBJECTFILENAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_transformInfoData 'f_OBJECT))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_transformInfoData 'f_OBJECTCONFIGFILENAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_transformInfoData 'f_OBJECTCONFIG))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_transformInfoData 'f_TEMPLATEFILENAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_transformInfoData 'f_TEMPLATE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_transformInfoData 'f_DATAFILENAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value l_transformInfoData 'f_DATA))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_BLOB_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED))
        (jm_append_1 l_stringBuffer (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_BIG_INT_UNSIGNED_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_PRIMARY_KEY))
        (jm_append_1 l_stringBuffer (slot-value l_transformInfoData 'f_NAME))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_END))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_createTable_0) (cl-defgeneric jm_createTable_0 (this)))
(cl-defmethod jm_createTable_0 ((this TransformInfoEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_createTable_1) this (jm_createTableStatement_0 this))))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this TransformInfoEntity) l_updatedValues)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AbSqlBean) (function jm_updateWhere_3) this (slot-value (TransformInfoData.jm_getInstance_0) 'f_NAME) (jm_get_1 l_updatedValues (slot-value (TransformInfoData.jm_getInstance_0) 'f_NAME)) l_updatedValues))))

    
(unless (fboundp 'jm_dropTable_0) (cl-defgeneric jm_dropTable_0 (this)))
(cl-defmethod jm_dropTable_0 ((this TransformInfoEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_dropTable_0) this)))))
(JR.inheritStatics "TransformInfoEntity" "AbSqlBean")
(JR.inheritStatics "TransformInfoEntity" "TransformInfoEntityInterface")


(JR.classPackage "TransformInfoEntity" "org.allbinary.data.tables.transform.info")

