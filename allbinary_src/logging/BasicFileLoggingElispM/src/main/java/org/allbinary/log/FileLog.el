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
;;;; package org.allbinary.log

(defclass FileLog (JObject)
  ())

(defvar FileLog.jcell_stringUtil :jnone)
(defun FileLog.jstatic_stringUtil ()
  (when (eq FileLog.jcell_stringUtil :jnone) (setq FileLog.jcell_stringUtil nil) (setq FileLog.jcell_stringUtil (StringUtil.jm_getInstance_0)))
  FileLog.jcell_stringUtil)
(defun FileLog.jset_stringUtil (value) (setq FileLog.jcell_stringUtil value))
(gv-define-simple-setter FileLog.jstatic_stringUtil FileLog.jset_stringUtil)

(defvar FileLog.jcell_logLength :jnone)
(defun FileLog.jstatic_logLength ()
  (when (eq FileLog.jcell_logLength :jnone) (setq FileLog.jcell_logLength 0) (setq FileLog.jcell_logLength 33000000))
  FileLog.jcell_logLength)
(defun FileLog.jset_logLength (value) (setq FileLog.jcell_logLength value))
(gv-define-simple-setter FileLog.jstatic_logLength FileLog.jset_logLength)

(defvar FileLog.jcell_logPath :jnone)
(defun FileLog.jstatic_logPath ()
  (when (eq FileLog.jcell_logPath :jnone) (setq FileLog.jcell_logPath nil) (setq FileLog.jcell_logPath (JR.unescape "g:\\\\log\\\\")))
  FileLog.jcell_logPath)
(defun FileLog.jset_logPath (value) (setq FileLog.jcell_logPath value))
(gv-define-simple-setter FileLog.jstatic_logPath FileLog.jset_logPath)

(defvar FileLog.jcell_extension :jnone)
(defun FileLog.jstatic_extension ()
  (when (eq FileLog.jcell_extension :jnone) (setq FileLog.jcell_extension nil) (setq FileLog.jcell_extension (JR.newString "dat")))
  FileLog.jcell_extension)
(defun FileLog.jset_extension (value) (setq FileLog.jcell_extension value))
(gv-define-simple-setter FileLog.jstatic_extension FileLog.jset_extension)

(defvar FileLog.jcell_fileName :jnone)
(defun FileLog.jstatic_fileName ()
  (when (eq FileLog.jcell_fileName :jnone) (setq FileLog.jcell_fileName nil) (setq FileLog.jcell_fileName (JR.newString (JR.concat "log." (FileLog.jstatic_extension)))))
  FileLog.jcell_fileName)
(defun FileLog.jset_fileName (value) (setq FileLog.jcell_fileName value))
(gv-define-simple-setter FileLog.jstatic_fileName FileLog.jset_fileName)

(defvar FileLog.jcell_backupFileName :jnone)
(defun FileLog.jstatic_backupFileName ()
  (when (eq FileLog.jcell_backupFileName :jnone) (setq FileLog.jcell_backupFileName nil) (setq FileLog.jcell_backupFileName (jm_concat_1 (FileLog.jstatic_fileName) ".bak")))
  FileLog.jcell_backupFileName)
(defun FileLog.jset_backupFileName (value) (setq FileLog.jcell_backupFileName value))
(gv-define-simple-setter FileLog.jstatic_backupFileName FileLog.jset_backupFileName)

(defvar FileLog.jcell_ORG_ALLBINARY :jnone)
(defun FileLog.jstatic_ORG_ALLBINARY ()
  (when (eq FileLog.jcell_ORG_ALLBINARY :jnone) (setq FileLog.jcell_ORG_ALLBINARY nil) (setq FileLog.jcell_ORG_ALLBINARY "org.allbinary: "))
  FileLog.jcell_ORG_ALLBINARY)
(defun FileLog.jset_ORG_ALLBINARY (value) (setq FileLog.jcell_ORG_ALLBINARY value))
(gv-define-simple-setter FileLog.jstatic_ORG_ALLBINARY FileLog.jset_ORG_ALLBINARY)

(defvar FileLog.jcell_firstTime :jnone)
(defun FileLog.jstatic_firstTime ()
  (when (eq FileLog.jcell_firstTime :jnone) (setq FileLog.jcell_firstTime nil) (setq FileLog.jcell_firstTime t))
  FileLog.jcell_firstTime)
(defun FileLog.jset_firstTime (value) (setq FileLog.jcell_firstTime value))
(gv-define-simple-setter FileLog.jstatic_firstTime FileLog.jset_firstTime)

(defvar FileLog.jcell_logFile :jnone)
(defun FileLog.jstatic_logFile ()
  (when (eq FileLog.jcell_logFile :jnone) (setq FileLog.jcell_logFile nil) (setq FileLog.jcell_logFile (File.jnew_2 (FileLog.jstatic_logPath) (FileLog.jstatic_fileName))))
  FileLog.jcell_logFile)
(defun FileLog.jset_logFile (value) (setq FileLog.jcell_logFile value))
(gv-define-simple-setter FileLog.jstatic_logFile FileLog.jset_logFile)

(defvar FileLog.jcell_logFileBak :jnone)
(defun FileLog.jstatic_logFileBak ()
  (when (eq FileLog.jcell_logFileBak :jnone) (setq FileLog.jcell_logFileBak nil) (setq FileLog.jcell_logFileBak nil))
  FileLog.jcell_logFileBak)
(defun FileLog.jset_logFileBak (value) (setq FileLog.jcell_logFileBak value))
(gv-define-simple-setter FileLog.jstatic_logFileBak FileLog.jset_logFileBak)

(defvar FileLog.jcell_fileOut :jnone)
(defun FileLog.jstatic_fileOut ()
  (when (eq FileLog.jcell_fileOut :jnone) (setq FileLog.jcell_fileOut nil) (setq FileLog.jcell_fileOut nil))
  FileLog.jcell_fileOut)
(defun FileLog.jset_fileOut (value) (setq FileLog.jcell_fileOut value))
(gv-define-simple-setter FileLog.jstatic_fileOut FileLog.jset_fileOut)

(defvar FileLog.jcell_backupIndex :jnone)
(defun FileLog.jstatic_backupIndex ()
  (when (eq FileLog.jcell_backupIndex :jnone) (setq FileLog.jcell_backupIndex 0) (setq FileLog.jcell_backupIndex 0))
  FileLog.jcell_backupIndex)
(defun FileLog.jset_backupIndex (value) (setq FileLog.jcell_backupIndex value))
(gv-define-simple-setter FileLog.jstatic_backupIndex FileLog.jset_backupIndex)

    
(defun FileLog.jnew_0 ()
  (let ((this (make-instance 'FileLog)))
    (FileLog.jinit_0 this)
    this))

(defun FileLog.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun FileLog.jm_createLogFile_0 ()
  (let (l_raFile l_canWrite)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (FileLog.jstatic_logFile) (File.jnew_2 (FileLog.jstatic_logPath) (FileLog.jstatic_fileName)))
            (if (not (FileLog.jstatic_firstTime))
                (progn
                (setf (FileLog.jstatic_fileOut) (BufferedWriter.jnew_1 (FileWriter.jnew_1 (FileLog.jstatic_logFile)))))
                (progn
                (setf (FileLog.jstatic_firstTime) nil)
                (setf l_raFile (RandomAccessFile.jnew_2 (FileLog.jstatic_logFile) "rw"))
                (jm_seek_1 l_raFile (jm_length_0 l_raFile))
                (setf (FileLog.jstatic_fileOut) (BufferedWriter.jnew_1 (FileWriter.jnew_1 (jm_getFD_0 l_raFile))))))
            (setf l_canWrite (jm_canWrite_0 (FileLog.jstatic_logFile)))
            (cl-return-from jreturn l_canWrite)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.println (JR.concat "Error Creating Log: " (JR.str l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun FileLog.jm_createLogFileBackup_0 ()
  (let (l_stringMaker l_line l_tmpOut l_tmpIn)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringMaker (StringMaker.jnew_0))
            (setf (FileLog.jstatic_logFileBak) (File.jnew_2 (FileLog.jstatic_logPath) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 l_stringMaker (FileLog.jstatic_backupFileName)) (slot-value (CommonSeps.jm_getInstance_0) 'f_PERIOD)) (FileLog.jstatic_backupIndex)))))
            (cl-block jbreak (while (jm_isFile_0 (FileLog.jstatic_logFileBak))
                    (cl-block jcontinue
                (setf (FileLog.jstatic_backupIndex) (JR.i32 (+ (FileLog.jstatic_backupIndex) 1)))
                (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                (setf (FileLog.jstatic_logFileBak) (File.jnew_2 (FileLog.jstatic_logPath) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 l_stringMaker (FileLog.jstatic_backupFileName)) (slot-value (CommonSeps.jm_getInstance_0) 'f_PERIOD)) (FileLog.jstatic_backupIndex))))))))
            (setf l_line "")
            (setf l_tmpOut (BufferedWriter.jnew_1 (FileWriter.jnew_1 (FileLog.jstatic_logFileBak))))
            (setf l_tmpIn (BufferedReader.jnew_1 (FileReader.jnew_1 (FileLog.jstatic_logFile))))
            (cl-block jbreak (while (jm_ready_0 l_tmpIn)
                    (cl-block jcontinue
                (setf l_line (jm_readLine_0 l_tmpIn))
                (jm_write_3 l_tmpOut l_line 0 (length l_line))
                (jm_newLine_0 l_tmpOut))))
            (jm_flush_0 l_tmpOut)
            (jm_close_0 l_tmpOut)
            (jm_close_0 l_tmpIn)
            (jm_delete_0 (FileLog.jstatic_logFile))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.println (JR.concat "Error Creating Backup: " (JR.str l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun FileLog.jm_put_3__1 (l_specialMessage l_anyType l_functionName)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FileLog.jm_put_4 l_specialMessage l_anyType l_functionName nil)))))

    
(defun FileLog.jm_put_4__1 (l_specialMessage l_anyType l_functionName l_exception)
  (let (l_length l_className l_message)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (eq (FileLog.jstatic_firstTime) t)
                (progn
                (FileLog.jm_createLogFileBackup_0)
                (if (eq (FileLog.jm_createLogFile_0) nil)
                    (progn
                    (cl-return-from jreturn (JR.newString "Log File Creation Error"))))))
            (setf l_length (JR.i64 (jm_length_0 (FileLog.jstatic_logFile))))
            (if (> l_length (FileLog.jstatic_logLength))
                (progn
                (if (or (not (FileLog.jm_createLogFileBackup_0)) (eq (FileLog.jm_createLogFile_0) nil))
                    (progn
                    (cl-return-from jreturn (JR.newString "Couldn't Create a Backup file"))))))
            (setf l_className (JR.newString (slot-value (FileLog.jstatic_stringUtil) 'f_NULL_STRING)))
            (if (null l_functionName)
                (progn
                (setf l_functionName (JR.newString (slot-value (FileLog.jstatic_stringUtil) 'f_NULL_STRING)))))
            (if (null l_specialMessage)
                (progn
                (setf l_specialMessage (JR.newString (slot-value (FileLog.jstatic_stringUtil) 'f_NULL_STRING)))))
            (if (not (null (JR.className l_anyType)))
                (progn
                (setf l_className (JR.newString (JR.className l_anyType)))))
            (setf l_message (jm_get_4 (LogFormatUtil.jm_getInstance_0) l_className l_functionName l_specialMessage l_exception))
            (jm_write_3 (FileLog.jstatic_fileOut) l_message 0 (length l_message))
            (jm_newLine_0 (FileLog.jstatic_fileOut))
            (jm_flush_0 (FileLog.jstatic_fileOut))
            (cl-return-from jreturn (JR.newString (JR.concat (FileLog.jstatic_ORG_ALLBINARY) l_message)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn (JR.newString (JR.concat "Error: " (JR.str l_e)))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun FileLog.jm_put_3__2 (l_specialMessage l_className l_functionName)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FileLog.jm_put_4 l_specialMessage l_className l_functionName nil)))))

(defun FileLog.jm_put_3 (l_specialMessage l_className l_functionName)
  (JR.overload (list
    (list (function FileLog.jm_put_3__1) (list "S" "L:Any" "S"))
    (list (function FileLog.jm_put_3__2) (list "S" "S" "S"))) l_specialMessage l_className l_functionName))

    
(defun FileLog.jm_put_4__2 (l_specialMessage l_className l_functionName l_exception)
  (let (l_length l_message)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (eq (FileLog.jstatic_firstTime) t)
                (progn
                (FileLog.jm_createLogFileBackup_0)
                (if (eq (FileLog.jm_createLogFile_0) nil)
                    (progn
                    (cl-return-from jreturn (JR.newString "Log File Creation Error"))))))
            (setf l_length (JR.i64 (jm_length_0 (FileLog.jstatic_logFile))))
            (if (> l_length (FileLog.jstatic_logLength))
                (progn
                (if (or (not (FileLog.jm_createLogFileBackup_0)) (eq (FileLog.jm_createLogFile_0) nil))
                    (progn
                    (cl-return-from jreturn (JR.newString "Couldn't Create a Backup file"))))))
            (if (null l_functionName)
                (progn
                (setf l_functionName (JR.newString (slot-value (FileLog.jstatic_stringUtil) 'f_NULL_STRING)))))
            (if (null l_specialMessage)
                (progn
                (setf l_specialMessage (JR.newString (slot-value (FileLog.jstatic_stringUtil) 'f_NULL_STRING)))))
            (setf l_message (jm_get_4 (LogFormatUtil.jm_getInstance_0) l_className l_functionName l_specialMessage l_exception))
            (jm_write_3 (FileLog.jstatic_fileOut) l_message 0 (length l_message))
            (jm_newLine_0 (FileLog.jstatic_fileOut))
            (jm_flush_0 (FileLog.jstatic_fileOut))
            (cl-return-from jreturn (JR.newString (JR.concat (FileLog.jstatic_ORG_ALLBINARY) l_message)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn (JR.newString (JR.concat "Error: " (JR.str l_e)))))) (t (signal (car jcaught) (cdr jcaught)))))))))

(defun FileLog.jm_put_4 (l_specialMessage l_className l_functionName l_exception)
  (JR.overload (list
    (list (function FileLog.jm_put_4__1) (list "S" "L:Any" "S" "L:Throwable"))
    (list (function FileLog.jm_put_4__2) (list "S" "S" "S" "L:Exception"))) l_specialMessage l_className l_functionName l_exception))

    
(defun FileLog.jm_getFilePath_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.concat (FileLog.jstatic_logPath) (FileLog.jstatic_fileName))))))


(JR.classPackage "FileLog" "org.allbinary.log")

