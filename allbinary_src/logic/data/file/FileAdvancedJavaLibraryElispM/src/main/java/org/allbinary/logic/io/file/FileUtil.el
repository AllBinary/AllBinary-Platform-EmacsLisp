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

;data/init/views/TestStore/template/type/genericTemplateObjectConfig.xml
(defclass FileUtil (JObject)
  ((f_logUtil :initform nil)
   (f_directory :initform nil)
   (f_logConfigTypeFactory :initform nil)
   (f_commonStrings :initform nil)
   (f_streamUtil :initform nil)
   (f_WRITE_LABEL :initform nil)
   (f_DATA_LABEL :initform nil)
   (f_WRITE_METHOD :initform nil)))

(defvar FileUtil.jcell_instance :jnone)
(defun FileUtil.jstatic_instance ()
  (when (eq FileUtil.jcell_instance :jnone) (setq FileUtil.jcell_instance nil) (setq FileUtil.jcell_instance (FileUtil.jnew_0)))
  FileUtil.jcell_instance)
(defun FileUtil.jset_instance (value) (setq FileUtil.jcell_instance value))
(gv-define-simple-setter FileUtil.jstatic_instance FileUtil.jset_instance)

    
(defun FileUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FileUtil.jstatic_instance)))))

    
(defun FileUtil.jnew_0 ()
  (let ((this (make-instance 'FileUtil)))
    (FileUtil.jinit_0 this)
    this))

(defun FileUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_directory) (Directory.jm_getInstance_0))
    (setf (slot-value this 'f_logConfigTypeFactory) (LogConfigTypeFactory.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_streamUtil) (StreamUtil.jm_getInstance_0))
    (setf (slot-value this 'f_WRITE_LABEL) "Write file: ")
    (setf (slot-value this 'f_DATA_LABEL) " data: ")
    (setf (slot-value this 'f_WRITE_METHOD) "write")
  (let ()
    (cl-block jreturn nil))
  this)

    
(JR.defmethod jm_write_2 ((this FileUtil) l_inputStream l_file)
  (JR.overload (list
    (list (lambda ( l_inputStream l_file) 
  (let (l_dataOutputStream)
    (cl-block jreturn
        (setf l_dataOutputStream (jm_getInstanceForAbFile_1 (DataOutputStreamFactory.jm_getInstance_0) l_file))
        (jm_write_2 this l_inputStream l_dataOutputStream)))) (list "L:InputStream" "L:AbFile"))
    (list (lambda ( l_inputStream l_dataOutputStream) 
  (let ()
    (cl-block jreturn
        (unwind-protect (progn
            (setf l_dataOutputStream (jm_get_3 (StreamUtil.jm_getInstance_0) l_inputStream l_dataOutputStream (JR.tagArray "B" (JR.newArray 0 16384))))
            (jm_flush_0 l_dataOutputStream))
            (progn
            (jm_close_1 (StreamUtil.jm_getInstance_0) l_dataOutputStream)))))) (list "L:InputStream" "L:AbDataOutputStream"))
    (list (lambda ( l_filePath l_string) 
  (let (l_dataOutputStream l_fileInputStreamFactory l_fileOutputStream)
    (cl-block jreturn
        (setf l_dataOutputStream nil)
        (unwind-protect (progn
            (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_WRITE_LABEL)) l_filePath) (JR.lexicalField this 'f_DATA_LABEL)) l_string)) this (JR.lexicalField this 'f_WRITE_METHOD))
            (setf l_fileInputStreamFactory (FileStreamFactory.jm_getInstance_0))
            (setf l_fileOutputStream (jm_getFileOutputStreamInstance_2 l_fileInputStreamFactory (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) l_filePath))
            (setf l_dataOutputStream (AbDataOutputStream.jnew_1 l_fileOutputStream))
            (jm_write_3 l_dataOutputStream (JR.getBytes l_string) 0 (length l_string))
            (jm_flush_0 l_dataOutputStream))
            (progn
            (jm_close_1 (StreamUtil.jm_getInstance_0) l_dataOutputStream)))))) (list "S" "S"))) l_inputStream l_file))

    
    
(unless (fboundp 'jm_write_3) (cl-defgeneric jm_write_3 (this p1 p2 p3)))
(cl-defmethod jm_write_3 ((this FileUtil) l_inputStream l_dataOutputStream l_buffer)
  (let ()
    (cl-block jreturn
        (unwind-protect (progn
            (setf l_dataOutputStream (jm_get_3 (StreamUtil.jm_getInstance_0) l_inputStream l_dataOutputStream l_buffer))
            (jm_flush_0 l_dataOutputStream))
            (progn
            (jm_close_1 (StreamUtil.jm_getInstance_0) l_dataOutputStream))))))

    
(JR.defmethod jm_copy_2 ((this FileUtil) l_dataInputStream l_dataOutputStream)
  (JR.overload (list
    (list (lambda ( l_dataInputStream l_dataOutputStream) 
  (let ()
    (cl-block jreturn
        (unwind-protect (progn
            (setf l_dataOutputStream (jm_get_3 (StreamUtil.jm_getInstance_0) l_dataInputStream l_dataOutputStream (JR.tagArray "B" (JR.newArray 0 16384))))
            (jm_flush_0 l_dataOutputStream))
            (progn
            (jm_close_1 (StreamUtil.jm_getInstance_0) l_dataOutputStream)
            (jm_close_1 (StreamUtil.jm_getInstance_0) l_dataInputStream)))))) (list "L:AbFileInputStream" "L:AbDataOutputStream"))
    (list (lambda ( l_fromAbPath l_to) 
  (let (l_COPY l_stringBuffer l_fromLocationFile l_toLocationFile l_fileArray l_file l_aFile l_index)
    (cl-block jreturn
        (setf l_COPY "copy")
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILE))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Copying AbPaths from: ")
                (jm_append_1 l_stringBuffer (jm_toString_0 l_fromAbPath))
                (jm_append_1 l_stringBuffer " to: ")
                (jm_append_1 l_stringBuffer (jm_toString_0 l_to))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) (FileUtil.jm_getInstance_0) l_COPY)))
            (if (null l_fromAbPath)
                (progn
                (JR.throw (JR.newException "Exception" "Cannot Copy From A Null Location"))))
            (if (null l_to)
                (progn
                (JR.throw (JR.newException "Exception" "Cannot Copy To A Null Location"))))
            (setf l_fromLocationFile (AbFile.jm_createAbFileFromAbPath_1 l_fromAbPath))
            (setf l_toLocationFile (AbFile.jm_createAbFileFromAbPath_1 l_to))
            (if (jm_isFile_0 l_fromLocationFile)
                (progn
                (if (jm_isDirectory_0 l_toLocationFile)
                    (progn
                    (setf l_file (AbFile.jm_createAbFileWithChild_2 l_toLocationFile (jm_getName_0 l_fromLocationFile)))
                    (jm_copyFile_2 this l_fromLocationFile l_file)
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILE))
                        (progn
                        (setf l_stringBuffer (StringMaker.jnew_0))
                        (jm_append_1 l_stringBuffer "Copied file=")
                        (jm_append_1 l_stringBuffer (jm_getName_0 l_fromLocationFile))
                        (jm_append_1 l_stringBuffer " from: ")
                        (jm_append_1 l_stringBuffer (jm_getPath_0 l_fromLocationFile))
                        (jm_append_1 l_stringBuffer " to: ")
                        (jm_append_1 l_stringBuffer (jm_getPath_0 l_toLocationFile))
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) (FileUtil.jm_getInstance_0) l_COPY))))
                    (progn
                    (jm_copyFile_2 this l_fromLocationFile l_toLocationFile)
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILE))
                        (progn
                        (setf l_stringBuffer (StringMaker.jnew_0))
                        (jm_append_1 l_stringBuffer "Copied file with new name ")
                        (jm_append_1 l_stringBuffer " from: ")
                        (jm_append_1 l_stringBuffer (jm_getPath_0 l_fromLocationFile))
                        (jm_append_1 l_stringBuffer " to: ")
                        (jm_append_1 l_stringBuffer (jm_getPath_0 l_toLocationFile))
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) (FileUtil.jm_getInstance_0) l_COPY))))))
                (if (and (jm_isDirectory_0 l_fromLocationFile) (jm_isDirectory_0 l_toLocationFile))
                (progn
                (if (= (jm_charAt_1 (jm_toFileSystemString_0 l_fromAbPath) (JR.i32 (- (jm_length_0 (jm_toFileSystemString_0 l_fromAbPath)) 1))) (File.jstatic_separatorChar))
                    (progn
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILE))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Copying subdirectories" (FileUtil.jm_getInstance_0) l_COPY)))
                    (setf l_fileArray (FileWrapperUtil.jm_wrapFiles_1 (jm_listFiles_0 l_fromLocationFile)))
                    (progn
                        (setf l_index 0)
                        (cl-block jbreak (while (< l_index (length l_fileArray))
                            (cl-block jcontinue
                        (setf l_file (aref l_fileArray l_index))
                        (if (jm_isFile_0 l_file)
                            (progn
                            (setf l_aFile (AbFile.jm_createAbFileWithChild_2 l_toLocationFile (jm_getName_0 l_file)))
                            (jm_copyFile_2 this l_file l_aFile))
                            (if (jm_isDirectory_0 l_file)
                            (progn
                            (jm_copyDirectory_2 this l_file l_toLocationFile))
                            (progn
                            (JR.throw (JR.newException "Exception" "File Copy Error"))))))
                            (setf l_index (JR.i32 (+ l_index 1))))))
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILE))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Copied subdirectories" (FileUtil.jm_getInstance_0) l_COPY))))
                    (progn
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILE))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Copyinhg directory" (FileUtil.jm_getInstance_0) l_COPY)))
                    (jm_copyDirectory_2 this l_fromLocationFile l_toLocationFile)
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILE))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Copied directory" (FileUtil.jm_getInstance_0) l_COPY))))))))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILEERROR))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Error Copying fromAbPath: ")
                (jm_append_1 l_stringBuffer (jm_toString_0 l_fromAbPath))
                (jm_append_1 l_stringBuffer " to: ")
                (jm_append_1 l_stringBuffer (jm_toString_0 l_to))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) (FileUtil.jm_getInstance_0) l_COPY l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:AbPath" "L:AbPath"))) l_dataInputStream l_dataOutputStream))

    
(unless (fboundp 'jm_fixPath_4) (cl-defgeneric jm_fixPath_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_fixPath_4 ((this FileUtil) l_file l_path l_realPath l_cloud)
  (let (l_beginIndex l_endIndex l_fixedPathString l_fixedPath l_string l_outPath)
    (cl-block jreturn
        (setf l_beginIndex (JR.i32 (+ (jm_indexOf_1 (jm_getPath_0 l_file) l_cloud) (length l_cloud))))
        (setf l_endIndex (jm_indexOf_1 (jm_getPath_0 l_file) (jm_getName_0 l_file)))
        (setf l_fixedPathString (JR.concat (jm_toFileSystemString_0 l_realPath) (jm_substring_2 (jm_getPath_0 l_file) l_beginIndex l_endIndex)))
        (setf l_fixedPath (AbPath.jnew_2 l_fixedPathString (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (jm_create_1 (JR.lexicalField this 'f_directory) l_fixedPath)
        (setf l_string (jm_toFileSystemString_0 l_fixedPath))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILE))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_string this "fixPath")))
        (setf l_outPath (AbPath.jnew_2 l_string (jm_getName_0 l_file)))
        (cl-return-from jreturn l_outPath))))

    
(JR.defmethod jm_copyToCloud_4 ((this FileUtil) l_file l_path l_realPath l_cloud)
  (JR.overload (list
    (list (lambda ( l_file l_path l_realPath l_cloud) 
  (let ()
    (cl-block jreturn
        (jm_copyToCloud_6 this l_file l_path l_realPath l_cloud nil nil)))) (list "L:AbFile" "L:AbPath" "L:AbPath" "S"))
    (list (lambda ( l_file l_outFile l_overwriteNewer l_overwriteAll) 
  (let (l_stringBuffer l_dataOutputStream l_fileInputStream)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (if (not (jm_copyPrepare_4 this l_file l_outFile l_overwriteNewer l_overwriteAll))
                (progn
                (cl-return-from jreturn))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILE))
                    (progn
                    (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                    (jm_append_1 l_stringBuffer "Out File: ")
                    (jm_append_1 l_stringBuffer (jm_getPath_0 l_outFile))
                    (jm_append_1 l_stringBuffer " In File: ")
                    (jm_append_1 l_stringBuffer (jm_getPath_0 l_file))
                    (jm_append_1 l_stringBuffer " to cloud.")
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) (FileUtil.jm_getInstance_0) "copyToCloud")))))
            (setf l_dataOutputStream (jm_getInstanceForAbFile_1 (DataOutputStreamFactory.jm_getInstance_0) l_outFile))
            (setf l_fileInputStream (AbFileLocalInputStream.jnew_1 l_file))
            (jm_copy_2 this l_fileInputStream l_dataOutputStream)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILEERROR))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Error Copying File File: ")
                (jm_append_1 l_stringBuffer (jm_toString_0 l_file))
                (jm_append_1 l_stringBuffer " to cloud.")
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) (FileUtil.jm_getInstance_0) "copyToCloud" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:AbFile" "L:AbFile" "Z" "Z"))) l_file l_path l_realPath l_cloud))

    
(unless (fboundp 'jm_copyToCloud_6) (cl-defgeneric jm_copyToCloud_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_copyToCloud_6 ((this FileUtil) l_file l_path l_realPath l_cloud l_overwriteNewer l_overwriteAll)
  (let (l_outPath l_outFile l_stringBuffer l_dataOutputStream l_fileInputStream)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_outPath (jm_fixPath_4 this l_file l_path l_realPath l_cloud))
            (setf l_outFile (AbFile.jm_createAbFileFromAbPath_1 l_outPath))
            (if (not (jm_copyPrepare_4 this l_file l_outFile l_overwriteNewer l_overwriteAll))
                (progn
                (cl-return-from jreturn))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILE))
                    (progn
                    (setf l_stringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_stringBuffer "Out File: ")
                    (jm_append_1 l_stringBuffer (jm_getPath_0 l_outFile))
                    (jm_append_1 l_stringBuffer " In File: ")
                    (jm_append_1 l_stringBuffer (jm_getPath_0 l_file))
                    (jm_append_1 l_stringBuffer " to cloud.")
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) (FileUtil.jm_getInstance_0) "copyToCloud")))))
            (setf l_dataOutputStream (jm_getInstanceForAbFile_1 (DataOutputStreamFactory.jm_getInstance_0) l_outFile))
            (setf l_fileInputStream (AbFileLocalInputStream.jnew_1 l_file))
            (jm_copy_2 this l_fileInputStream l_dataOutputStream)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILEERROR))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Error Copying File File: ")
                (jm_append_1 l_stringBuffer (jm_toString_0 l_file))
                (jm_append_1 l_stringBuffer " to cloud.")
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) (FileUtil.jm_getInstance_0) "copyToCloud" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_copyToCloud_2) (cl-defgeneric jm_copyToCloud_2 (this p1 p2)))
(cl-defmethod jm_copyToCloud_2 ((this FileUtil) l_file l_outFile)
  (let ()
    (cl-block jreturn
        (jm_copyToCloud_4 this l_file l_outFile nil nil))))

    
    
(unless (fboundp 'jm_copyPrepare_4) (cl-defgeneric jm_copyPrepare_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_copyPrepare_4 ((this FileUtil) l_fromFile l_toFile l_overwriteNewer l_overwriteAll)
  (let (l_stringBuffer)
    (cl-block jreturn
        (if (jm_exists_0 l_toFile)
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (if l_overwriteAll
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILE))
                    (progn
                    (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                    (jm_append_1 l_stringBuffer "Overwriting File: ")
                    (jm_append_1 l_stringBuffer (jm_getPath_0 l_toFile))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) (FileUtil.jm_getInstance_0) "copyFile")))
                (jm_delete_0 l_toFile)
                (jm_createNewFile_0 l_toFile))
                (if (and (< (jm_lastModified_0 l_toFile) (jm_lastModified_0 l_fromFile)) l_overwriteNewer)
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILE))
                    (progn
                    (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                    (jm_append_1 l_stringBuffer "Newer by: ")
                    (jm_appendlong_1 l_stringBuffer (JR.i64 (- (jm_lastModified_0 l_fromFile) (jm_lastModified_0 l_toFile))))
                    (jm_append_1 l_stringBuffer "ms ")
                    (jm_append_1 l_stringBuffer "Copying File: ")
                    (jm_append_1 l_stringBuffer (jm_getPath_0 l_toFile))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) (FileUtil.jm_getInstance_0) "copyFile")))
                (jm_delete_0 l_toFile)
                (jm_createNewFile_0 l_toFile))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILE))
                    (progn
                    (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                    (jm_append_1 l_stringBuffer "File Already Exists")
                    (if l_overwriteNewer
                        (progn
                        (jm_append_1 l_stringBuffer " And Is Not Older"))
                        (progn
                        (jm_append_1 l_stringBuffer " And Not A In Overwrite Mode")))
                    (jm_append_1 l_stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_COLON_SEP))
                    (jm_append_1 l_stringBuffer (jm_getPath_0 l_toFile))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) (FileUtil.jm_getInstance_0) "copyFile")))
                (cl-return-from jreturn nil)))))
            (progn
            (jm_createNewFile_0 l_toFile)))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_copyFile_2) (cl-defgeneric jm_copyFile_2 (this p1 p2)))
(cl-defmethod jm_copyFile_2 ((this FileUtil) l_fromFile l_toFile)
  (let ()
    (cl-block jreturn
        (jm_copyFile_4 this l_fromFile l_toFile nil nil))))

    
(unless (fboundp 'jm_copyFile_4) (cl-defgeneric jm_copyFile_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_copyFile_4 ((this FileUtil) l_fromFile l_toFile l_overwriteNewer l_overwriteAll)
  (let (l_stringBuffer l_dataOutputStream l_fileInputStream)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILE))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Copying ")
                (jm_appendlong_1 l_stringBuffer (JR.i64 (jm_length_0 l_fromFile)))
                (jm_append_1 l_stringBuffer " bytes from File: ")
                (jm_append_1 l_stringBuffer (jm_getPath_0 l_fromFile))
                (jm_append_1 l_stringBuffer " to: ")
                (jm_append_1 l_stringBuffer (jm_getPath_0 l_toFile))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) (FileUtil.jm_getInstance_0) "copyFile")))
            (if (not (jm_copyPrepare_4 this l_fromFile l_toFile l_overwriteNewer l_overwriteAll))
                (progn
                (cl-return-from jreturn)))
            (setf l_dataOutputStream (jm_getInstanceForAbFile_1 (DataOutputStreamFactory.jm_getInstance_0) l_toFile))
            (setf l_fileInputStream (AbFileInputStream.jm_createFromAbFile_1 l_fromFile))
            (jm_copy_2 this l_fileInputStream l_dataOutputStream)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILEERROR))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Error Copying File fromFile: ")
                (jm_append_1 l_stringBuffer (jm_toString_0 l_fromFile))
                (jm_append_1 l_stringBuffer " to: ")
                (jm_append_1 l_stringBuffer (jm_toString_0 l_toFile))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) (FileUtil.jm_getInstance_0) "copyFile" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun FileUtil.jm_getNewDirectory_1 (l_fromFile)
  (let (l_newDirectory l_separatorChar l_lastIndex)
    (cl-block jreturn
        (setf l_newDirectory (jm_getPath_0 l_fromFile))
        (setf l_separatorChar (slot-value (FilePathData.jm_getInstance_0) 'f_PATH_START))
        (if (jm_isType_1 (AbIOSystem.jm_getInstance_0) "com.vobject.appengine.java.io")
            (progn
            (setf l_separatorChar (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))))
        (setf l_lastIndex (JR.lastIndexOf l_newDirectory l_separatorChar))
        (if (>= l_lastIndex (length l_newDirectory))
            (progn
            (setf l_newDirectory (JR.substring l_newDirectory 0 (JR.i32 (- (length l_newDirectory) 1))))
            (setf l_lastIndex (JR.lastIndexOf l_newDirectory l_separatorChar))))
        (cl-return-from jreturn (JR.substring l_newDirectory l_lastIndex (length l_newDirectory))))))

    
(unless (fboundp 'jm_copyDirectoryPortion_6) (cl-defgeneric jm_copyDirectoryPortion_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_copyDirectoryPortion_6 ((this FileUtil) l_fromDirectoryAbPath l_toDirectoryAbPath l_overwriteNewer l_overwriteAll l_current l_total)
  (let (l_file l_fileList l_size l_stringBuffer l_portion l_start l_end l_nextFile l_path l_beginIndex l_newPath l_toFile l_index)
    (cl-block jreturn
        (setf l_file (AbFile.jm_createAbFileFromAbPath_1 l_fromDirectoryAbPath))
        (if (not (jm_isDirectory_0 l_file))
            (progn
            (JR.throw (JR.newException "Exception" (JR.concat "Not a directory: " (jm_getPath_0 l_file))))))
        (setf l_fileList (jm_search_2 (JR.lexicalField this 'f_directory) l_file t))
        (setf l_size (jm_size_0 l_fileList))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "Searched: ")
        (jm_append_1 l_stringBuffer (jm_getPath_0 l_file))
        (jm_append_1 l_stringBuffer " Total: ")
        (jm_appendint_1 l_stringBuffer l_size)
        (setf l_portion (JR.i32 (+ (JR.idiv l_size l_total) 1)))
        (setf l_start (JR.i32 (* l_portion l_current)))
        (setf l_end (JR.i32 (+ l_start l_portion)))
        (if (> l_end l_size)
            (progn
            (setf l_end l_size)))
        (jm_append_1 l_stringBuffer " Section: ")
        (jm_appendint_1 l_stringBuffer l_start)
        (jm_append_1 l_stringBuffer " - ")
        (jm_appendint_1 l_stringBuffer l_end)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILE))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) (FileUtil.jm_getInstance_0) "copySomeFilesToDirectory()")))
        (setf l_nextFile nil)
        (progn
            (setf l_index l_start)
            (cl-block jbreak (while (< l_index l_end)
                (cl-block jcontinue
            (setf l_nextFile (jm_get_1 l_fileList l_index))
            (if (jm_isDirectory_0 l_nextFile)
                (progn
                nil)
                (progn
                (setf l_path (jm_getPath_0 (AbPath.jnew_2 (jm_getPath_0 l_nextFile) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
                (setf l_beginIndex (jm_length_0 (jm_getPath_0 l_fromDirectoryAbPath)))
                (if (< (JR.indexOf l_path (URLGLOBALS.jm_getWebappPath_0)) 0)
                    (progn
                    (setf l_beginIndex (JR.i32 (- l_beginIndex (jm_length_0 (jm_getPath_0 (AbPath.jnew_2 (URLGLOBALS.jm_getWebappPath_0) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))))))
                (setf l_newPath (JR.concat (jm_toFileSystemString_0 l_toDirectoryAbPath) (JR.substring l_path l_beginIndex)))
                (setf l_toFile (AbFile.jm_createAbFileFromAbPath_1 (AbPath.jnew_2 l_newPath (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
                (jm_copyFile_4 this l_nextFile l_toFile l_overwriteNewer l_overwriteAll))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_copyDirectory_2) (cl-defgeneric jm_copyDirectory_2 (this p1 p2)))
(cl-defmethod jm_copyDirectory_2 ((this FileUtil) l_fromFile l_to)
  (let (l_stringBuffer l_newDirectory l_newDirectoryAbPath l_fileArray l_size l_file l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILE))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Copying Directory from: ")
                (jm_append_1 l_stringBuffer (jm_getPath_0 l_fromFile))
                (jm_append_1 l_stringBuffer " to: ")
                (jm_append_1 l_stringBuffer (jm_getPath_0 l_to))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) (FileUtil.jm_getInstance_0) "copyDirectory")))
            (setf l_newDirectory (FileUtil.jm_getNewDirectory_1 l_fromFile))
            (setf l_newDirectoryAbPath (AbPath.jnew_2 (JR.concat (JR.concat (jm_getPath_0 l_to) (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR)) l_newDirectory) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
            (if (not (jm_create_1 (JR.lexicalField this 'f_directory) l_newDirectoryAbPath))
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat "Failed to create directory: " (JR.str l_newDirectoryAbPath))))))
            (setf l_fileArray (FileWrapperUtil.jm_wrapFiles_1 (jm_listFiles_0 l_fromFile)))
            (setf l_size (length l_fileArray))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILE))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Copying ")
                (jm_appendint_1 l_stringBuffer l_size)
                (jm_append_1 l_stringBuffer " files from: ")
                (jm_append_1 l_stringBuffer (jm_getPath_0 l_fromFile))
                (jm_append_1 l_stringBuffer " to: ")
                (jm_append_1 l_stringBuffer (jm_getPath_0 l_to))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) (FileUtil.jm_getInstance_0) "copyDirectory")))
            (setf l_file nil)
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_file (aref l_fileArray l_index))
                (if (jm_isFile_0 l_file)
                    (progn
                    (jm_copyFile_2 this l_file (AbFile.jm_createAbFilePathAndName_2 (jm_toString_0 l_newDirectoryAbPath) (jm_getName_0 l_file))))
                    (if (jm_isDirectory_0 l_file)
                    (progn
                    (jm_copyDirectory_2 this l_file (AbFile.jm_createAbFileFromAbPath_1 l_newDirectoryAbPath)))
                    (progn
                    (JR.throw (JR.newException "Exception" "File Copy Error"))))))
                    (setf l_index (JR.i32 (+ l_index 1))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (JR.lexicalField this 'f_logConfigTypeFactory) 'f_FILEERROR))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Error Copying Directory fromFile: ")
                (jm_append_1 l_stringBuffer (jm_toString_0 l_fromFile))
                (jm_append_1 l_stringBuffer " to: ")
                (jm_append_1 l_stringBuffer (jm_toString_0 l_to))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) (FileUtil.jm_getInstance_0) "copyDirectory" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
    
(unless (fboundp 'jm_shouldSkip_2) (cl-defgeneric jm_shouldSkip_2 (this p1 p2)))
(cl-defmethod jm_shouldSkip_2 ((this FileUtil) l_file l_skipFiles)
  (let (l_size l_skipFile l_index)
    (cl-block jreturn
        (setf l_size (length l_skipFiles))
        (setf l_skipFile nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_skipFile (aref l_skipFiles l_index))
            (if (= (jm_compareTo_1 (jm_getPath_0 l_file) l_skipFile) 0)
                (progn
                (cl-return-from jreturn t))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn nil))))

    
    
(unless (fboundp 'jm_loadFileAsList_3) (cl-defgeneric jm_loadFileAsList_3 (this p1 p2 p3)))
(cl-defmethod jm_loadFileAsList_3 ((this FileUtil) l_file l_max l_byteArray1)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_loadFileAsList_3 (FileUtil2.jm_getInstance_0) l_file l_max l_byteArray1)))))


(JR.classPackage "FileUtil" "org.allbinary.logic.io.file")

