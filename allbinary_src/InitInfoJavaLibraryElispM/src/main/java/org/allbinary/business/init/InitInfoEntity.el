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
;;;; package org.allbinary.business.init

(defclass InitInfoEntity (InitSql)
  ((f_NAME :initform nil)
   (f_NOTHING :initform nil)
   (f_tableName :initform nil)
   (f_tableData :initform nil)
   (f_NOT_IN_DB :initform nil)
   (f_METHOD_GET :initform nil)
   (f_METHOD_IS :initform nil)
   (f_METHOD_ADD :initform nil)
   (f_CREATED_SUCCESS :initform nil)
   (f_FAILED_TO_CREATE :initform nil)))

    
(defun InitInfoEntity.jnew_0 ()
  (let ((this (make-instance 'InitInfoEntity)))
    (InitInfoEntity.jinit_0 this)
    this))

(defun InitInfoEntity.jinit_0 (this)
  (let (l_stringBuffer)
    (cl-block jreturn
        (progn (JR.superInit "InitSql" 1 this (UserDbInitInfo.jnew_0))
    (setf (slot-value this 'f_NAME) "InitInfoEntity")
    (setf (slot-value this 'f_NOTHING) "NOTHING")
    (setf (slot-value this 'f_tableName) "initdata")
    
    (setf (slot-value this 'f_NOT_IN_DB) "Not In DB")
    (setf (slot-value this 'f_METHOD_GET) "get()")
    (setf (slot-value this 'f_METHOD_IS) "is()")
    (setf (slot-value this 'f_METHOD_ADD) "add()")
    (setf (slot-value this 'f_CREATED_SUCCESS) " Created Successfully")
    (setf (slot-value this 'f_FAILED_TO_CREATE) "Failed to create ") nil)
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CREATE_TABLE))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_tableName))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_START))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_NOTHING))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (InitInfo.jm_getInstance_0) 'f_TESTING))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (InitInfo.jm_getInstance_0) 'f_TESTHTMLPATH))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (InitInfo.jm_getInstance_0) 'f_MAINPATH))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlTypeStrings) 'f_MAX_CHAR_COLUMN_NOT_NULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_PRIMARY_KEY))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_NOTHING))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_END))
        (setf (JR.lexicalField this 'f_tableData) (jm_toString_0 l_stringBuffer))
        (jm_setTable_1 this (JR.lexicalField this 'f_tableName))))
  this)

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this InitInfoEntity))
  (let (l_keyAndValue l_hashMap)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_keyAndValue (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_keyAndValue (JR.lexicalField this 'f_NOTHING) (JR.lexicalField this 'f_NOTHING))
            (setf l_hashMap (jm_getRow_1 this l_keyAndValue))
            (if (not (null l_hashMap))
                (progn
                (jm_set_1 (InitInfo.jm_getInstance_0) l_hashMap)
                (cl-return-from jreturn t))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADER))
                    (progn
                    (PreLogUtil.jm_put_3 (JR.lexicalField this 'f_NOT_IN_DB) (JR.lexicalField this 'f_NAME) (JR.lexicalField this 'f_METHOD_GET))))
                (cl-return-from jreturn nil)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADERERROR))
                (progn
                (PreLogUtil.jm_putOE_4 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) (JR.lexicalField this 'f_NAME) (JR.lexicalField this 'f_METHOD_GET) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_is_0) (cl-defgeneric jm_is_0 (this)))
(cl-defmethod jm_is_0 ((this InitInfoEntity))
  (let (l_keyAndValue l_hashMap)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_keyAndValue (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_keyAndValue (JR.lexicalField this 'f_NOTHING) (JR.lexicalField this 'f_NOTHING))
            (setf l_hashMap (jm_getRow_1 this l_keyAndValue))
            (if (not (null l_hashMap))
                (progn
                (cl-return-from jreturn t))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADER))
                    (progn
                    (PreLogUtil.jm_put_3 (JR.lexicalField this 'f_NOT_IN_DB) (JR.lexicalField this 'f_NAME) (JR.lexicalField this 'f_METHOD_IS))))
                (cl-return-from jreturn nil)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADERERROR))
                (progn
                (PreLogUtil.jm_putOE_4 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) (JR.lexicalField this 'f_NAME) (JR.lexicalField this 'f_METHOD_IS) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this InitInfoEntity))
  (let ()
    (cl-block jreturn
        (jm_updateWhere_3 this (JR.lexicalField this 'f_NOTHING) (JR.lexicalField this 'f_NOTHING) (jm_toHashMap_0 (InitInfo.jm_getInstance_0))))))

    
(unless (fboundp 'jm_add_0) (cl-defgeneric jm_add_0 (this)))
(cl-defmethod jm_add_0 ((this InitInfoEntity))
  (let (l_values)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_values (BasicArrayListD.jnew_0))
            (jm_add_1 l_values (JR.lexicalField this 'f_NOTHING))
            (jm_add_1 l_values (jm_getTesting_0 (InitInfo.jm_getInstance_0)))
            (jm_add_1 l_values (jm_getTestHtmlPath_0 (InitInfo.jm_getInstance_0)))
            (jm_add_1 l_values (jm_getMainPath_0 (InitInfo.jm_getInstance_0)))
            (jm_insert_1 this l_values)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADERERROR))
                (progn
                (PreLogUtil.jm_putOE_4 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) (JR.lexicalField this 'f_NAME) (JR.lexicalField this 'f_METHOD_ADD) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_createTable_0) (cl-defgeneric jm_createTable_0 (this)))
(cl-defmethod jm_createTable_0 ((this InitInfoEntity))
  (let (l_stringBuffer)
    (cl-block jreturn
        (if (JR.superCall (quote InitSql) (function jm_createTable_1) this (JR.lexicalField this 'f_tableData))
            (progn
            (cl-return-from jreturn (JR.concat (JR.lexicalField this 'f_tableName) (JR.lexicalField this 'f_CREATED_SUCCESS))))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_FAILED_TO_CREATE))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_tableData))
            (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))))
(JR.inheritStatics "InitInfoEntity" "InitSql")


(JR.classPackage "InitInfoEntity" "org.allbinary.business.init")

