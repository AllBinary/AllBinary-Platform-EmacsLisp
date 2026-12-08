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
;;;; package org.allbinary.logic.io.file

(defclass AbFile (JObject)
  ((f_file :initform nil)))

(JR.registerInterfaces (quote AbFile) (quote (AbFileInterface )))

(defvar AbFile.jcell_NULL_FILE :jnone)
(defun AbFile.jstatic_NULL_FILE ()
  (when (eq AbFile.jcell_NULL_FILE :jnone) (setq AbFile.jcell_NULL_FILE nil) (setq AbFile.jcell_NULL_FILE (AbFile.jm_createAbFileFromRawPath_1 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
  AbFile.jcell_NULL_FILE)
(defun AbFile.jset_NULL_FILE (value) (setq AbFile.jcell_NULL_FILE value))
(gv-define-simple-setter AbFile.jstatic_NULL_FILE AbFile.jset_NULL_FILE)

    
(defun AbFile.jm_createAbFileWithChild_2 (l_file l_childPathName)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFile.jnew_1 (File.jnew_2 (jm_getFile_0 l_file) l_childPathName))))))

    
(defun AbFile.jm_createAbFile_1 (l_filePath)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFile.jnew_1 (File.jnew_1 (jm_toFileSystemString_0 (AbPath.jnew_2 l_filePath (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))))))

    
(defun AbFile.jm_createAbFilePathAndName_2 (l_filePath l_fileName)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFile.jnew_1 (File.jnew_2 (jm_toFileSystemString_0 (AbPath.jnew_2 l_filePath (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))) l_fileName))))))

    
(defun AbFile.jm_createAbFileFromAbPath_1 (l_abPath)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFile.jnew_1 (File.jnew_1 (jm_toFileSystemString_0 l_abPath)))))))

    
(defun AbFile.jm_createAbFileFromRawPath_1 (l_filePath)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFile.jnew_1 (File.jnew_1 l_filePath))))))

    
(defun AbFile.jnew_1 (l_file)
  (let ((this (make-instance 'AbFile)))
    (AbFile.jinit_1 this l_file)
    this))

(defun AbFile.jinit_1 (this l_file)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_file) l_file)))
  this)

    
(unless (fboundp 'jm_getFile_0) (cl-defgeneric jm_getFile_0 (this)))
(cl-defmethod jm_getFile_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_file)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getName_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_getParent_0) (cl-defgeneric jm_getParent_0 (this)))
(cl-defmethod jm_getParent_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getParent_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_getParentFile_0) (cl-defgeneric jm_getParentFile_0 (this)))
(cl-defmethod jm_getParentFile_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getParentFile_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_getPath_0) (cl-defgeneric jm_getPath_0 (this)))
(cl-defmethod jm_getPath_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getPath_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_isAbsolute_0) (cl-defgeneric jm_isAbsolute_0 (this)))
(cl-defmethod jm_isAbsolute_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isAbsolute_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_getAbsolutePath_0) (cl-defgeneric jm_getAbsolutePath_0 (this)))
(cl-defmethod jm_getAbsolutePath_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAbsolutePath_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_getAbsoluteFile_0) (cl-defgeneric jm_getAbsoluteFile_0 (this)))
(cl-defmethod jm_getAbsoluteFile_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAbsoluteFile_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_getCanonicalPath_0) (cl-defgeneric jm_getCanonicalPath_0 (this)))
(cl-defmethod jm_getCanonicalPath_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getCanonicalPath_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_getCanonicalFile_0) (cl-defgeneric jm_getCanonicalFile_0 (this)))
(cl-defmethod jm_getCanonicalFile_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getCanonicalFile_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_toURI_0) (cl-defgeneric jm_toURI_0 (this)))
(cl-defmethod jm_toURI_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toURI_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_canRead_0) (cl-defgeneric jm_canRead_0 (this)))
(cl-defmethod jm_canRead_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_canRead_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_canWrite_0) (cl-defgeneric jm_canWrite_0 (this)))
(cl-defmethod jm_canWrite_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_canWrite_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_exists_0) (cl-defgeneric jm_exists_0 (this)))
(cl-defmethod jm_exists_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_exists_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_isDirectory_0) (cl-defgeneric jm_isDirectory_0 (this)))
(cl-defmethod jm_isDirectory_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isDirectory_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_isFile_0) (cl-defgeneric jm_isFile_0 (this)))
(cl-defmethod jm_isFile_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isFile_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_isHidden_0) (cl-defgeneric jm_isHidden_0 (this)))
(cl-defmethod jm_isHidden_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isHidden_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_lastModified_0) (cl-defgeneric jm_lastModified_0 (this)))
(cl-defmethod jm_lastModified_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_lastModified_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_length_0) (cl-defgeneric jm_length_0 (this)))
(cl-defmethod jm_length_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i64 (jm_length_0 (JR.lexicalField this 'f_file)))))))

    
(unless (fboundp 'jm_createNewFile_0) (cl-defgeneric jm_createNewFile_0 (this)))
(cl-defmethod jm_createNewFile_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_createNewFile_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_delete_0) (cl-defgeneric jm_delete_0 (this)))
(cl-defmethod jm_delete_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_delete_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_deleteOnExit_0) (cl-defgeneric jm_deleteOnExit_0 (this)))
(cl-defmethod jm_deleteOnExit_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (jm_deleteOnExit_0 (JR.lexicalField this 'f_file)))))

    
(unless (fboundp 'jm_list_0) (cl-defgeneric jm_list_0 (this)))
(cl-defmethod jm_list_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_list_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_listWithFilter_1) (cl-defgeneric jm_listWithFilter_1 (this p1)))
(cl-defmethod jm_listWithFilter_1 ((this AbFile) l_filter)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_list_1 (JR.lexicalField this 'f_file) l_filter)))))

    
(unless (fboundp 'jm_listFiles_0) (cl-defgeneric jm_listFiles_0 (this)))
(cl-defmethod jm_listFiles_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_listFiles_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_listFilesFileNameFilter_1) (cl-defgeneric jm_listFilesFileNameFilter_1 (this p1)))
(cl-defmethod jm_listFilesFileNameFilter_1 ((this AbFile) l_filter)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_listFiles_1 (JR.lexicalField this 'f_file) l_filter)))))

    
(unless (fboundp 'jm_listFilesFileFilter_1) (cl-defgeneric jm_listFilesFileFilter_1 (this p1)))
(cl-defmethod jm_listFilesFileFilter_1 ((this AbFile) l_filter)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_listFiles_1 (JR.lexicalField this 'f_file) l_filter)))))

    
(unless (fboundp 'jm_mkdir_0) (cl-defgeneric jm_mkdir_0 (this)))
(cl-defmethod jm_mkdir_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_mkdir_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_mkdirs_0) (cl-defgeneric jm_mkdirs_0 (this)))
(cl-defmethod jm_mkdirs_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_mkdirs_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_renameTo_1) (cl-defgeneric jm_renameTo_1 (this p1)))
(cl-defmethod jm_renameTo_1 ((this AbFile) l_dest)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_renameTo_1 (JR.lexicalField this 'f_file) (jm_getFile_0 l_dest))))))

    
(unless (fboundp 'jm_setLastModified_1) (cl-defgeneric jm_setLastModified_1 (this p1)))
(cl-defmethod jm_setLastModified_1 ((this AbFile) l_time)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_setLastModified_1 (JR.lexicalField this 'f_file) l_time)))))

    
(unless (fboundp 'jm_setReadOnly_0) (cl-defgeneric jm_setReadOnly_0 (this)))
(cl-defmethod jm_setReadOnly_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_setReadOnly_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_setWritable_2) (cl-defgeneric jm_setWritable_2 (this p1 p2)))
(cl-defmethod jm_setWritable_2 ((this AbFile) l_writable l_ownerOnly)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_setExecutable_2 (JR.lexicalField this 'f_file) l_writable l_ownerOnly)))))

    
(unless (fboundp 'jm_setWritable_1) (cl-defgeneric jm_setWritable_1 (this p1)))
(cl-defmethod jm_setWritable_1 ((this AbFile) l_writable)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_setWritable_1 (JR.lexicalField this 'f_file) l_writable)))))

    
(unless (fboundp 'jm_setReadable_2) (cl-defgeneric jm_setReadable_2 (this p1 p2)))
(cl-defmethod jm_setReadable_2 ((this AbFile) l_readable l_ownerOnly)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_setReadable_2 (JR.lexicalField this 'f_file) l_readable l_ownerOnly)))))

    
(unless (fboundp 'jm_setReadable_1) (cl-defgeneric jm_setReadable_1 (this p1)))
(cl-defmethod jm_setReadable_1 ((this AbFile) l_readable)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_setReadable_1 (JR.lexicalField this 'f_file) l_readable)))))

    
(unless (fboundp 'jm_setExecutable_2) (cl-defgeneric jm_setExecutable_2 (this p1 p2)))
(cl-defmethod jm_setExecutable_2 ((this AbFile) l_executable l_ownerOnly)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_setExecutable_2 (JR.lexicalField this 'f_file) l_executable l_ownerOnly)))))

    
(unless (fboundp 'jm_setExecutable_1) (cl-defgeneric jm_setExecutable_1 (this p1)))
(cl-defmethod jm_setExecutable_1 ((this AbFile) l_executable)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_setExecutable_1 (JR.lexicalField this 'f_file) l_executable)))))

    
(unless (fboundp 'jm_canExecute_0) (cl-defgeneric jm_canExecute_0 (this)))
(cl-defmethod jm_canExecute_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_canExecute_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_getTotalSpace_0) (cl-defgeneric jm_getTotalSpace_0 (this)))
(cl-defmethod jm_getTotalSpace_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getTotalSpace_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_getFreeSpace_0) (cl-defgeneric jm_getFreeSpace_0 (this)))
(cl-defmethod jm_getFreeSpace_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getFreeSpace_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_getUsableSpace_0) (cl-defgeneric jm_getUsableSpace_0 (this)))
(cl-defmethod jm_getUsableSpace_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getUsableSpace_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_compareTo_1) (cl-defgeneric jm_compareTo_1 (this p1)))
(cl-defmethod jm_compareTo_1 ((this AbFile) l_pathname)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_compareTo_1 (JR.lexicalField this 'f_file) l_pathname)))))

    
(unless (fboundp 'jm_equals_1) (cl-defgeneric jm_equals_1 (this p1)))
(cl-defmethod jm_equals_1 ((this AbFile) l_obj)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_equalsNotstring_2 (TsUtil.jm_getInstance_0) (JR.lexicalField this 'f_file) l_obj)))))

    
(unless (fboundp 'jm_hashCode_0) (cl-defgeneric jm_hashCode_0 (this)))
(cl-defmethod jm_hashCode_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_hashCode_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this AbFile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (JR.lexicalField this 'f_file))))))
(JR.inheritStatics "AbFile" "AbFileInterface")


(JR.classPackage "AbFile" "org.allbinary.logic.io.file")

