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
  ((f_logUtil :initform nil)
   (f_EXTENSION :initform nil)
   (f_END :initform nil)
   (f_SAVING_BACKUP_PATH :initform nil)
   (f_FILE_LABEL :initform nil)
   (f_METHOD_RESTORE_TABLE :initform nil)
   (f_METHOD_BACKUP_TABLE :initform nil)
   (f_METHOD_BACKUP_FILE :initform nil)
   (f_METHOD_GET_OUTPUT_STREAM :initform nil)
   (f_TABLE_CREATION_SUCCESS :initform nil)
   (f_DROPPED_SUCCESS :initform nil)
   (f_SAVING :initform nil)
   (f_APPENDING :initform nil)
   (f_TABLE_LABEL :initform nil)
   (f_BACKUP_SUCCESS :initform nil)
   (f_ERROR_CREATING :initform nil)
   (f_TOTAL_LABEL :initform nil)
   (f_SECTION_LABEL :initform nil)
   (f_DASH :initform nil)
   (f_PORTION_RESTORED :initform nil)
   (f_specialCharArray :initform nil)
   (f_NEW_LINE :initform nil)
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
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_EXTENSION) ".adb")
    (setf (slot-value this 'f_END) (JR.unescape "')\\n"))
    (setf (slot-value this 'f_SAVING_BACKUP_PATH) "Saving Backup: Path: ")
    (setf (slot-value this 'f_FILE_LABEL) " File: ")
    (setf (slot-value this 'f_METHOD_RESTORE_TABLE) "restoreTable()")
    (setf (slot-value this 'f_METHOD_BACKUP_TABLE) "backupTable()")
    (setf (slot-value this 'f_METHOD_BACKUP_FILE) "backupFile()")
    (setf (slot-value this 'f_METHOD_GET_OUTPUT_STREAM) "getOutputStream()")
    (setf (slot-value this 'f_TABLE_CREATION_SUCCESS) "Table Creation Successful: ")
    (setf (slot-value this 'f_DROPPED_SUCCESS) " Dropped Successfully")
    (setf (slot-value this 'f_SAVING) "Saving: ")
    (setf (slot-value this 'f_APPENDING) "Appending: ")
    (setf (slot-value this 'f_TABLE_LABEL) "Table: ")
    (setf (slot-value this 'f_BACKUP_SUCCESS) " Backup Success")
    (setf (slot-value this 'f_ERROR_CREATING) "Error Creating: ")
    (setf (slot-value this 'f_TOTAL_LABEL) " Total: ")
    (setf (slot-value this 'f_SECTION_LABEL) " Section: ")
    (setf (slot-value this 'f_DASH) " - ")
    (setf (slot-value this 'f_PORTION_RESTORED) " Portion Restored")
    (setf (slot-value this 'f_specialCharArray) (vector 10 12 13))
    (setf (slot-value this 'f_NEW_LINE) (JR.unescape "\\\\n"))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_sqlStrings) (SqlStrings.jm_getInstance_0))
  this)

    
(defun AbSqlTableUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbSqlTableUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getOutputStream_2) (cl-defgeneric jm_getOutputStream_2 (this p1 p2)))
(cl-defmethod jm_getOutputStream_2 ((this AbSqlTableUtil) l_backupPath l_tableName)
  (let (l_fileName l_backupFilePath l_backupFile l_outputStream)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_fileName (JR.concat l_tableName (JR.lexicalField this 'f_EXTENSION)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_SAVING) l_tableName) this (JR.lexicalField this 'f_METHOD_GET_OUTPUT_STREAM))))
            (setf l_backupFilePath (AbPath.jnew_2 l_backupPath l_fileName))
            (setf l_backupFile (AbFile.jm_createAbFile_1 l_backupFilePath))
            (if (jm_exists_0 l_backupFile)
                (progn
                (jm_backupFile_3 this l_backupFilePath l_backupPath l_tableName)
                (jm_delete_0 l_backupFile)))
            (jm_createNewFile_0 l_backupFile)
            (setf l_outputStream (AbFileOutputStream.jnew_1 l_backupFile))
            (cl-return-from jreturn l_outputStream)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Create File" this (JR.lexicalField this 'f_METHOD_GET_OUTPUT_STREAM) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_backupFile_3) (cl-defgeneric jm_backupFile_3 (this p1 p2 p3)))
(cl-defmethod jm_backupFile_3 ((this AbSqlTableUtil) l_path l_backupPath l_tableName)
  (let (l_calendar l_timeLong l_time l_stringBuffer l_fileName l_backupAbPath l_backupFileBak)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_calendar (Calendar.jm_getInstance_0))
            (setf l_timeLong (jm_getTimeInMillis_0 l_calendar))
            (setf l_time (jm_toString_0 l_timeLong))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (setf l_fileName (JR.concat l_tableName (JR.lexicalField this 'f_EXTENSION)))
            (jm_append_1 l_stringBuffer l_backupPath)
            (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
            (jm_append_1 l_stringBuffer l_time)
            (setf l_backupAbPath (AbPath.jnew_1 (jm_toString_0 l_stringBuffer)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_SAVING_BACKUP_PATH))
                (jm_append_1 l_stringBuffer (jm_toFileSystemString_0 l_backupAbPath))
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_FILE_LABEL))
                (jm_append_1 l_stringBuffer l_fileName)
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (JR.lexicalField this 'f_METHOD_BACKUP_FILE))))
            (Directory.jm_create_1 l_backupAbPath)
            (setf l_backupFileBak (AbFile.jm_createAbFile_1 (jm_toFileSystemString_0 l_backupAbPath)))
            (jm_createNewFile_0 l_backupFileBak)
            (jm_copy_2 (FileUtil.jm_getInstance_0) l_path l_backupAbPath)
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (JR.lexicalField this 'f_METHOD_BACKUP_FILE) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_convertNewLines_1) (cl-defgeneric jm_convertNewLines_1 (this p1)))
(cl-defmethod jm_convertNewLines_1 ((this AbSqlTableUtil) l_value)
  (let (l_stringBuffer l_index l_lastIndex l_nextLine)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_index 0)
        (setf l_lastIndex 0)
        (cl-block jbreak (while (< l_index (length l_value))
                (cl-block jcontinue
            (setf l_index (JR.indexOf l_value (aref (JR.lexicalField this 'f_specialCharArray) 0) l_lastIndex))
            (if (/= l_index (JR.i32 (- 1)))
                (progn
                (setf l_nextLine (JR.substring l_value l_lastIndex (JR.i32 (- l_index 1))))
                (jm_append_1 l_stringBuffer l_nextLine)
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_NEW_LINE))
                (setf l_lastIndex (JR.i32 (+ l_index 1))))
                (progn
                (cl-return-from jbreak))))))
        (if (< l_lastIndex (length l_value))
            (progn
            (jm_append_1 l_stringBuffer (JR.substring l_value l_lastIndex (length l_value)))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_backupTable_1) (cl-defgeneric jm_backupTable_1 (this p1)))
(cl-defmethod jm_backupTable_1 ((this AbSqlTableUtil) l_abSqlTable)
  (let (l_tableName l_count l_sqlStatement l_path l_rset l_rsmd l_colNum l_QUERY_START l_stringBuffer l_outputStream l_value l_i l_sqlStatementLine)
    (cl-block jreturn
        (setf l_tableName (jm_getTableName_0 l_abSqlTable))
        (condition-case jcaught (progn
            (setf l_count 0)
            (setf l_sqlStatement (JR.concat (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SELECT_ALL_FROM) l_tableName))
            (setf l_path (JR.concat (URLGLOBALS.jm_getMainPath_0) (slot-value (PATH_GLOBALS.jm_getInstance_0) 'f_BACKUP_PATH)))
            (if (not (Directory.jm_create_1 (AbPath.jnew_1 l_path)))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_ERROR_CREATING) l_path) this (JR.lexicalField this 'f_METHOD_BACKUP_TABLE))))))
            (setf l_rset (jm_executeSQLStatement_1 l_abSqlTable l_sqlStatement))
            (setf l_rsmd (jm_getMetaData_0 l_rset))
            (setf l_colNum (jm_getColumnCount_0 l_rsmd))
            (setf l_QUERY_START (JR.toString (jm_append_1 (jm_append_1 (jm_append_1 (StringBuilder.jnew_0) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_INSERT_INTO)) l_tableName) (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_VALUES))))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (setf l_outputStream (jm_getOutputStream_2 this l_path l_tableName))
            (cl-block jbreak (while (jm_next_0 l_rset)
                    (cl-block jcontinue
                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                (jm_append_1 l_stringBuffer l_QUERY_START)
                (progn
                    (setf l_i 1)
                    (cl-block jbreak (while (< l_i l_colNum)
                        (cl-block jcontinue
                    (setf l_value (jm_getString_1 l_rset l_i))
                    (jm_append_1 l_stringBuffer (jm_convertNewLines_1 this l_value))
                    (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sqlStrings) 'f_SINGLE_QUOTE_COMMA_SEP)))
                        (setf l_i (JR.i32 (+ l_i 1))))))
                (jm_append_1 l_stringBuffer (jm_getString_1 l_rset l_colNum))
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_END))
                (setf l_sqlStatementLine (jm_toString_0 l_stringBuffer))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_APPENDING) l_sqlStatementLine) this (JR.lexicalField this 'f_METHOD_BACKUP_TABLE))))
                (jm_write_1 l_outputStream (JR.getBytes l_sqlStatementLine)))))
            (jm_close_1 (StreamUtil.jm_getInstance_0) l_outputStream)
            (cl-return-from jreturn (JR.concat (JR.concat (JR.lexicalField this 'f_TABLE_LABEL) l_tableName) (JR.lexicalField this 'f_BACKUP_SUCCESS)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.unescape "Backup Table Failed\\nSQL Statement") this (JR.lexicalField this 'f_METHOD_BACKUP_TABLE) l_e)))
            (cl-return-from jreturn (JR.concat (JR.concat (JR.lexicalField this 'f_TABLE_LABEL) l_tableName) " Backup Failed")))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_restoreTable_2) (cl-defgeneric jm_restoreTable_2 (this p1 p2)))
(cl-defmethod jm_restoreTable_2 ((this AbSqlTableUtil) l_abSqlTable l_portion)
  (let (l_tableName l_path l_current l_backupFile l_bufferedLineReader l_size l_section l_start l_end l_stringBuffer l_line)
    (cl-block jreturn
        (setf l_tableName (jm_getTableName_0 l_abSqlTable))
        (condition-case jcaught (progn
            (setf l_path (JR.concat (URLGLOBALS.jm_getMainPath_0) (slot-value (PATH_GLOBALS.jm_getInstance_0) 'f_BACKUP_PATH)))
            (setf l_current (jm_intValue_0 (jm_getCurrent_0 l_portion)))
            (if (= l_current 0)
                (progn
                (if (Directory.jm_create_1 (AbPath.jnew_1 l_path))
                    (progn
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_ERROR_CREATING) l_path) this (JR.lexicalField this 'f_METHOD_RESTORE_TABLE))))))))
            (setf l_backupFile (AbFile.jm_createAbFile_2 l_path (JR.concat l_tableName (JR.lexicalField this 'f_EXTENSION))))
            (setf l_bufferedLineReader (BufferedLineReader.jnew_1 l_backupFile))
            (setf l_size (jm_getSize_0 l_bufferedLineReader))
            (setf l_section (JR.i64 (+ (JR.ldiv l_size (JR.i64 (jm_intValue_0 (jm_getTotal_0 l_portion)))) 1)))
            (setf l_start (JR.i64 (* l_section (JR.i64 l_current))))
            (setf l_end (JR.i64 (+ l_start l_section)))
            (if (> l_end l_size)
                (progn
                (setf l_end l_size)))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_TOTAL_LABEL))
            (jm_append_1 l_stringBuffer l_size)
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_SECTION_LABEL))
            (jm_append_1 l_stringBuffer l_start)
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_DASH))
            (jm_append_1 l_stringBuffer l_end)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (JR.lexicalField this 'f_METHOD_RESTORE_TABLE))))
            (jm_readUpToLines_1 l_bufferedLineReader l_start)
            (setf l_line (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
            (cl-block jbreak (while (and (< (JR.i64 (jm_getCurrent_0 l_bufferedLineReader)) l_end) (jm_ready_0 l_bufferedLineReader))
                    (cl-block jcontinue
                (setf l_line (jm_readLine_0 l_bufferedLineReader))
                (if (> (length l_line) 1)
                    (progn
                    (jm_executeSQLStatement_1 l_abSqlTable l_line))))))
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_TABLE_LABEL))
            (jm_append_1 l_stringBuffer l_tableName)
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_PORTION_RESTORED))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.unescape "Restore Table Failed\\nSQL Statement") this (JR.lexicalField this 'f_METHOD_RESTORE_TABLE) l_e)))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_TABLE_LABEL))
            (jm_append_1 l_stringBuffer l_tableName)
            (jm_append_1 l_stringBuffer " Restoration Failed")
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "AbSqlTableUtil" "org.allbinary.logic.communication.sql")

