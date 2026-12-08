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
;;;; package org.allbinary.logic.communication.sql

(defclass AbSqlBean (AbSqlRow)
  ((f_logUtil :initform nil)
   (f_METHOD_GET_FIELD :initform nil)
   (f_METHOD_IS_SUBSET_OF_ENTRY :initform nil)))

    
(defun AbSqlBean.jnew_1 (l_databaseConnectionInfoInterface)
  (let ((this (make-instance 'AbSqlBean)))
    (AbSqlBean.jinit_1 this l_databaseConnectionInfoInterface)
    this))

(defun AbSqlBean.jinit_1 (this l_databaseConnectionInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbSqlRow" 1 this l_databaseConnectionInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_METHOD_GET_FIELD) "getField")
    (setf (slot-value this 'f_METHOD_IS_SUBSET_OF_ENTRY) "isSubsetOfEntry") nil)))
  this)

    
(unless (fboundp 'jm_getField_3) (cl-defgeneric jm_getField_3 (this p1 p2 p3)))
(cl-defmethod jm_getField_3 ((this AbSqlBean) l_key l_value l_requestedField)
  (let (l_stringBuffer l_sqlStatement l_field l_rset)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SELECT))
        (jm_append_1 l_stringBuffer l_requestedField)
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_FROM))
        (jm_append_1 l_stringBuffer (jm_getTableName_0 this))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_WHERE))
        (jm_append_1 l_stringBuffer l_key)
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_EQUAL_QUOTE))
        (jm_append_1 l_stringBuffer l_value)
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CLOSE_QUOTE))
        (setf l_sqlStatement (jm_toString_0 l_stringBuffer))
        (condition-case jcaught (progn
            (setf l_field (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
            (setf l_rset (jm_executeSQLStatement_1 this l_sqlStatement))
            (cl-block jbreak (while (jm_next_0 l_rset)
                    (cl-block jcontinue
                (setf l_field (jm_getString_1 l_rset l_requestedField))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                    (progn
                    (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                    (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SQL_STATEMENT_LABEL))
                    (jm_append_1 l_stringBuffer l_sqlStatement)
                    (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_FIELD_VALUE))
                    (jm_append_1 l_stringBuffer l_field)
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (JR.lexicalField this 'f_METHOD_GET_FIELD))))
                (cl-return-from jreturn l_field))))
            (cl-return-from jreturn nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_FAILED_SQL_STATEMENT)) l_sqlStatement) this (JR.lexicalField this 'f_METHOD_GET_FIELD) l_e)))
            (cl-return-from jreturn (JR.concat (JR.str (JR.lexicalField this 'f_FAILED_SQL_STATEMENT)) l_sqlStatement)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getField_2) (cl-defgeneric jm_getField_2 (this p1 p2)))
(cl-defmethod jm_getField_2 ((this AbSqlBean) l_keysAndValues l_requestedField)
  (let (l_stringBuffer l_field l_set l_keyArray l_size l_key l_value l_i l_sqlStatement l_rset)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SELECT))
        (jm_append_1 l_stringBuffer l_requestedField)
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_FROM))
        (jm_append_1 l_stringBuffer (jm_getTableName_0 this))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_WHERE))
        (condition-case jcaught (progn
            (setf l_field (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
            (setf l_set (jm_keySet_0 l_keysAndValues))
            (setf l_keyArray (jm_toArray_0 l_set))
            (setf l_size (length l_keyArray))
            (setf l_key nil)
            (setf l_value nil)
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i l_size)
                    (cl-block jcontinue
                (setf l_key (aref l_keyArray l_i))
                (setf l_value (JR.newString (jm_get_1 l_keysAndValues l_key)))
                (jm_append_1 l_stringBuffer l_key)
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_EQUAL_QUOTE))
                (jm_append_1 l_stringBuffer l_value)
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CLOSE_QUOTE))
                (if (< l_i (JR.i32 (- l_size 1)))
                    (progn
                    (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_AND)))))
                    (setf l_i (JR.i32 (+ l_i 1))))))
            (setf l_sqlStatement (jm_toString_0 l_stringBuffer))
            (setf l_rset (jm_executeSQLStatement_1 this l_sqlStatement))
            (cl-block jbreak (while (jm_next_0 l_rset)
                    (cl-block jcontinue
                (setf l_field (jm_getString_1 l_rset l_requestedField))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                    (progn
                    (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                    (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SQL_STATEMENT_LABEL))
                    (jm_append_1 l_stringBuffer l_sqlStatement)
                    (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_FIELD_VALUE))
                    (jm_append_1 l_stringBuffer l_field)
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (JR.lexicalField this 'f_METHOD_GET_FIELD))))
                (cl-return-from jreturn l_field))))
            (cl-return-from jreturn nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_sqlStatement (jm_toString_0 l_stringBuffer))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_FAILED_SQL_STATEMENT)) l_sqlStatement) this (JR.lexicalField this 'f_METHOD_GET_FIELD) l_e)))
            (cl-return-from jreturn (JR.concat (JR.str (JR.lexicalField this 'f_FAILED_SQL_STATEMENT)) l_sqlStatement)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isSubsetOfEntry_3) (cl-defgeneric jm_isSubsetOfEntry_3 (this p1 p2 p3)))
(cl-defmethod jm_isSubsetOfEntry_3 ((this AbSqlBean) l_key l_value l_columnsAndValues)
  (let (l_stringBuffer l_keyArray l_size l_i l_sqlStatement l_rset l_columnName l_field l_keyArray2 l_size2)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SELECT))
        (condition-case jcaught (progn
            (setf l_keyArray (jm_toArray_0 (jm_keySet_0 l_columnsAndValues)))
            (setf l_size (length l_keyArray))
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
            (jm_append_1 l_stringBuffer l_key)
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i l_size)
                    (cl-block jcontinue
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
                (jm_append_1 l_stringBuffer (JR.toString (aref l_keyArray l_i))))
                    (setf l_i (JR.i32 (+ l_i 1))))))
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_FROM))
            (jm_append_1 l_stringBuffer (jm_getTableName_0 this))
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_WHERE))
            (jm_append_1 l_stringBuffer l_key)
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_EQUAL_QUOTE))
            (jm_append_1 l_stringBuffer l_value)
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_CLOSE_QUOTE))
            (setf l_sqlStatement (jm_toString_0 l_stringBuffer))
            (setf l_rset (jm_executeSQLStatement_1 this l_sqlStatement))
            (setf l_columnName nil)
            (setf l_field nil)
            (cl-block jbreak (while (jm_next_0 l_rset)
                    (cl-block jcontinue
                (setf l_keyArray2 (jm_toArray_0 (jm_keySet_0 l_columnsAndValues)))
                (setf l_size2 (length l_keyArray2))
                (progn
                    (setf l_i 0)
                    (cl-block jbreak (while (< l_i l_size2)
                        (cl-block jcontinue
                    (setf l_columnName (JR.toString (aref l_keyArray2 l_i)))
                    (setf l_field (JR.toString (jm_getObject_1 l_rset l_columnName)))
                    (if (/= (JR.compareTo l_field (jm_get_1 l_columnsAndValues l_columnName)) 0)
                        (progn
                        (cl-return-from jreturn (GLOBALS2.jstatic_NOTASUBSET)))))
                        (setf l_i (JR.i32 (+ l_i 1)))))))))
            (if (not (eq (jm_getRow_0 l_rset) 1))
                (progn
                (cl-return-from jreturn (GLOBALS2.jstatic_NOTASUBSET)))
                (progn
                (cl-return-from jreturn (GLOBALS2.jstatic_ISASUBSET))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_sqlStatement (jm_toString_0 l_stringBuffer))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_FAILED_SQL_STATEMENT)) l_sqlStatement) this (JR.lexicalField this 'f_METHOD_IS_SUBSET_OF_ENTRY) l_e)))
            (cl-return-from jreturn (JR.concat (JR.str (JR.lexicalField this 'f_FAILED_SQL_STATEMENT)) l_sqlStatement)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "AbSqlBean" "AbSqlRow")


(JR.classPackage "AbSqlBean" "org.allbinary.logic.communication.sql")

