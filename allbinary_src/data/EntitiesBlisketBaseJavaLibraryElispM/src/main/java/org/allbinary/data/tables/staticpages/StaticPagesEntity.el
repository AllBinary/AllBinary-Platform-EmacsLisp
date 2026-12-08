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
;;;; package org.allbinary.data.tables.staticpages

(defclass StaticPagesEntity (AbSqlBean)
  ((f_logUtil :initform nil)
   (f_basicItemData :initform nil)
   (f_TABLENAME :initform nil)))

(JR.registerInterfaces (quote StaticPagesEntity) (quote (StaticPagesEntityInterface )))

    
(defun StaticPagesEntity.jnew_0 ()
  (let ((this (make-instance 'StaticPagesEntity)))
    (StaticPagesEntity.jinit_0 this)
    this))

(defun StaticPagesEntity.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlBean" 1 this (StaticPagesDbInitInfo.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
    (setf (slot-value this 'f_TABLENAME) "staticpages") nil)
        (jm_setTableName_1 this (JR.lexicalField this 'f_TABLENAME))))
  this)

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this StaticPagesEntity) l_values)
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

    
(unless (fboundp 'jm_getFile_2) (cl-defgeneric jm_getFile_2 (this p1 p2)))
(cl-defmethod jm_getFile_2 ((this StaticPagesEntity) l_store l_keywords)
  (let (l_whereHashMap l_file)
    (cl-block jreturn
        (setf l_whereHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_whereHashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) l_store)
        (jm_put_2 l_whereHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_KEYWORDS) l_keywords)
        (setf l_file (JR.superCall (quote AbSqlBean) (function jm_getField_2) this l_whereHashMap (SearchData.jstatic_PAGE)))
        (cl-return-from jreturn l_file))))

    
(unless (fboundp 'jm_delete_1) (cl-defgeneric jm_delete_1 (this p1)))
(cl-defmethod jm_delete_1 ((this StaticPagesEntity) l_keywords)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AbSqlBean) (function jm_deleteWhere_2) this (slot-value (JR.lexicalField this 'f_basicItemData) 'f_KEYWORDS) l_keywords))))

    
(unless (fboundp 'jm_dropTable_0) (cl-defgeneric jm_dropTable_0 (this)))
(cl-defmethod jm_dropTable_0 ((this StaticPagesEntity))
  (let (l_returnStr)
    (cl-block jreturn
        (setf l_returnStr (JR.superCall (quote AbSqlBean) (function jm_dropTable_0) this))
        (cl-return-from jreturn l_returnStr))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this StaticPagesEntity) l_updatedValues)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AbSqlBean) (function jm_updateWhere_3) this (slot-value (JR.lexicalField this 'f_basicItemData) 'f_KEYWORDS) (jm_get_1 l_updatedValues (slot-value (JR.lexicalField this 'f_basicItemData) 'f_KEYWORDS)) l_updatedValues))))

    
(unless (fboundp 'jm_createTableStatement_0) (cl-defgeneric jm_createTableStatement_0 (this)))
(cl-defmethod jm_createTableStatement_0 ((this StaticPagesEntity))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CREATE_TABLE)) (JR.lexicalField this 'f_TABLENAME)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_START)) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_SIXTY_CHAR_COLUMN_NOT_NULL)) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_KEYWORDS)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (SearchData.jstatic_PAGE)) (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_PRIMARY_KEY)) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)) (slot-value (CommonSeps.jm_getInstance_0) 'f_COMMA_SEP)) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_KEYWORDS)) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_END))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_createTable_0) (cl-defgeneric jm_createTable_0 (this)))
(cl-defmethod jm_createTable_0 ((this StaticPagesEntity))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbSqlBean) (function jm_createTable_1) this (jm_createTableStatement_0 this))))))
(JR.inheritStatics "StaticPagesEntity" "AbSqlBean")
(JR.inheritStatics "StaticPagesEntity" "StaticPagesEntityInterface")


(JR.classPackage "StaticPagesEntity" "org.allbinary.data.tables.staticpages")

