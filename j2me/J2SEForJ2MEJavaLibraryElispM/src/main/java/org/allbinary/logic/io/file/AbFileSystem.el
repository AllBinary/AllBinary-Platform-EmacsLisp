;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2026 AllBinary 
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
;;;; package org.allbinary.logic.io.file

;J2SEForJ2ME
(defclass AbFileSystem (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

(defvar AbFileSystem.jcell_instance :jnone)
(defun AbFileSystem.jstatic_instance ()
  (when (eq AbFileSystem.jcell_instance :jnone) (setq AbFileSystem.jcell_instance nil) (setq AbFileSystem.jcell_instance (AbFileSystem.jnew_0)))
  AbFileSystem.jcell_instance)
(defun AbFileSystem.jset_instance (value) (setq AbFileSystem.jcell_instance value))
(gv-define-simple-setter AbFileSystem.jstatic_instance AbFileSystem.jset_instance)

(defun AbFileSystem.jnew_0 ()
  (let ((this (make-instance 'AbFileSystem)))
    (AbFileSystem.jinit_0 this)
    this))

(defun AbFileSystem.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)

    
(defun AbFileSystem.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFileSystem.jstatic_instance)))))

    
(unless (fboundp 'jm_isDirectoryOrFile_1) (cl-defgeneric jm_isDirectoryOrFile_1 (this p1)))
(cl-defmethod jm_isDirectoryOrFile_1 ((this AbFileSystem) l_path)
  (let (l_file)
    (cl-block jreturn
        (setf l_file (File.jnew_1 l_path))
        (cl-return-from jreturn (or (jm_isDirectory_0 l_file) (jm_isFile_0 l_file))))))

    
(unless (fboundp 'jm_isDirectory_1) (cl-defgeneric jm_isDirectory_1 (this p1)))
(cl-defmethod jm_isDirectory_1 ((this AbFileSystem) l_path)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isDirectory_0 (File.jnew_1 l_path))))))

    
(unless (fboundp 'jm_getFilesAsStringArrayForPath_1) (cl-defgeneric jm_getFilesAsStringArrayForPath_1 (this p1)))
(cl-defmethod jm_getFilesAsStringArrayForPath_1 ((this AbFileSystem) l_currentDirPath)
  (let (l_file)
    (cl-block jreturn
        (setf l_file (File.jnew_1 l_currentDirPath))
        (if (jm_exists_0 l_file)
            (progn
            (cl-return-from jreturn (jm_list_0 l_file)))
            (progn
            (cl-return-from jreturn (jm_getArrayInstance_0 (StringUtil.jm_getInstance_0))))))))

    
(unless (fboundp 'jm_readAsString_1) (cl-defgeneric jm_readAsString_1 (this p1)))
(cl-defmethod jm_readAsString_1 ((this AbFileSystem) l_fileName)
  (let (l_bytes)
    (cl-block jreturn
        (setf l_bytes (JR.tagArray "B" (JR.newArray 0 1000000)))
        (cl-return-from jreturn (jm_readAsString_2 this l_fileName l_bytes)))))

    
(unless (fboundp 'jm_readAsString_2) (cl-defgeneric jm_readAsString_2 (this p1 p2)))
(cl-defmethod jm_readAsString_2 ((this AbFileSystem) l_fileName l_bytes)
  (let (l_closeable l_idFile l_size)
    (cl-block jreturn
        (setf l_closeable (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
        (unwind-protect (condition-case jcaught (progn
            (setf l_idFile (FileInputStream.jnew_1 l_fileName))
            (setf l_closeable l_idFile)
            (setf l_size (jm_read_1 l_idFile l_bytes))
            (if (> l_size 0)
                (progn
                (cl-return-from jreturn (JR.fromChars l_bytes 0 l_size))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "readAsString" l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (jm_close_1 this l_closeable)))
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_close_1) (cl-defgeneric jm_close_1 (this p1)))
(cl-defmethod jm_close_1 ((this AbFileSystem) l_closeable)
  (let (l_inputStream)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (null l_closeable))
                (progn
                (setf l_inputStream l_closeable)
                (jm_close_0 l_inputStream)))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CLOSE) l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun AbFileSystem.jm_main_1 (l_args)
  (let (l_isDirectory)
    (cl-block jreturn
        (setf l_isDirectory (jm_isDirectory_1 (AbFileSystem.jm_getInstance_0) "c:"))
        (JR.println (JR.concat "isDirectory: " (JR.boolean l_isDirectory))))))


(JR.classPackage "AbFileSystem" "org.allbinary.logic.io.file")

