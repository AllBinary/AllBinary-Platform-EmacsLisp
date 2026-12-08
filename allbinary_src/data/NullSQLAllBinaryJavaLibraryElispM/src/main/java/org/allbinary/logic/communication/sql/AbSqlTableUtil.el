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

(defclass AbSqlTableUtil (JObject)
  ((f_TABLE_LABEL :initform nil)
   (f_stringUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_commonSeps :initform nil)
   (f_sqlStrings :initform nil)))

(defvar AbSqlTableUtil.jcell_instance :jnone)
(defun AbSqlTableUtil.jstatic_instance ()
  (when (eq AbSqlTableUtil.jcell_instance :jnone) (setq AbSqlTableUtil.jcell_instance nil) (setq AbSqlTableUtil.jcell_instance (AbSqlTableUtil.jnew_0)))
  AbSqlTableUtil.jcell_instance)
(defun AbSqlTableUtil.jset_instance (value) (setq AbSqlTableUtil.jcell_instance value))
(gv-define-simple-setter AbSqlTableUtil.jstatic_instance AbSqlTableUtil.jset_instance)

(defun AbSqlTableUtil.jnew_0 ()
  (let ((this (make-instance 'AbSqlTableUtil)))
    (AbSqlTableUtil.jinit_0 this)
    this))

(defun AbSqlTableUtil.jinit_0 (this)
    (setf (slot-value this 'f_TABLE_LABEL) "Table: ")
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_sqlStrings) (SqlStrings.jm_getInstance_0))
  this)

    
(defun AbSqlTableUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbSqlTableUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_backupTable_1) (cl-defgeneric jm_backupTable_1 (this p1)))
(cl-defmethod jm_backupTable_1 ((this AbSqlTableUtil) l_abSqlTable)
  (let (l_tableName)
    (cl-block jreturn
        (setf l_tableName (jm_getTableName_0 l_abSqlTable))
        (cl-return-from jreturn (JR.concat (JR.concat (JR.lexicalField this 'f_TABLE_LABEL) l_tableName) " Backup Failed")))))

    
(unless (fboundp 'jm_restoreTable_2) (cl-defgeneric jm_restoreTable_2 (this p1 p2)))
(cl-defmethod jm_restoreTable_2 ((this AbSqlTableUtil) l_abSqlTable l_portion)
  (let (l_tableName l_stringBuffer)
    (cl-block jreturn
        (setf l_tableName (jm_getTableName_0 l_abSqlTable))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_TABLE_LABEL))
        (jm_append_1 l_stringBuffer l_tableName)
        (jm_append_1 l_stringBuffer " Restoration Failed")
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "AbSqlTableUtil" "org.allbinary.logic.communication.sql")

