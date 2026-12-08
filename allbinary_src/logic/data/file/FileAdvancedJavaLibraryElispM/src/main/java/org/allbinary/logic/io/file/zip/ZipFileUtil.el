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
;;;; package org.allbinary.logic.io.file.zip

(defclass ZipFileUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

(defvar ZipFileUtil.jcell_instance :jnone)
(defun ZipFileUtil.jstatic_instance ()
  (when (eq ZipFileUtil.jcell_instance :jnone) (setq ZipFileUtil.jcell_instance nil) (setq ZipFileUtil.jcell_instance (ZipFileUtil.jnew_0)))
  ZipFileUtil.jcell_instance)
(defun ZipFileUtil.jset_instance (value) (setq ZipFileUtil.jcell_instance value))
(gv-define-simple-setter ZipFileUtil.jstatic_instance ZipFileUtil.jset_instance)

(defun ZipFileUtil.jnew_0 ()
  (let ((this (make-instance 'ZipFileUtil)))
    (ZipFileUtil.jinit_0 this)
    this))

(defun ZipFileUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)

    
(defun ZipFileUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ZipFileUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_create_2) (cl-defgeneric jm_create_2 (this p1 p2)))
(cl-defmethod jm_create_2 ((this ZipFileUtil) l_outFilename l_fileBasicArrayList)
  (let (l_zipFile l_outputStream l_streamUtil l_stringBuffer l_byteArray l_fileInputStream l_size l_current l_file l_i)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_zipFile (AbFile.jm_createAbFile_1 l_outFilename))
            (if (jm_exists_0 l_zipFile)
                (progn
                (jm_delete_0 l_zipFile)))
            (jm_createNewFile_0 l_zipFile)
            (setf l_outputStream (ZipOutputStream.jnew_1 (AbFileOutputStream.jm_createFromAbFile_1 l_zipFile)))
            (setf l_streamUtil (StreamUtil.jm_getInstance_0))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (setf l_byteArray (JR.tagArray "B" (JR.newArray 0 16384)))
            (setf l_fileInputStream nil)
            (setf l_size (jm_size_0 l_fileBasicArrayList))
            (setf l_current 0)
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i l_size)
                    (cl-block jcontinue
                (setf l_file (jm_get_1 l_fileBasicArrayList l_i))
                (if (jm_isDirectory_0 l_file)
                    (progn
                    nil)
                    (if (jm_isFile_0 l_file)
                    (progn
                    (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                    (jm_appendint_1 l_stringBuffer l_current)
                    (jm_append_1 l_stringBuffer " Creating Zip File Entry: ")
                    (jm_append_1 l_stringBuffer (jm_getPath_0 l_file))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "create()")
                    (condition-case jcaught (progn
                        (setf l_fileInputStream (AbFileInputStream.jm_createFromAbFile_1 l_file))
                        (jm_putNextEntry_1 l_outputStream (ZipEntry.jnew_1 (jm_getPath_0 l_file)))
                        (jm_get_3 l_streamUtil l_fileInputStream l_outputStream l_byteArray)
                        (jm_closeEntry_0 l_outputStream)
                        (jm_close_1 l_streamUtil l_fileInputStream)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Skipping File (Probably Local): " (jm_getPath_0 l_file)) this "create()"))) (t (signal (car jcaught) (cdr jcaught)))))))))
                (setf l_current (JR.i32 (+ l_current 1))))
                    (setf l_i (JR.i32 (+ l_i 1))))))
            (jm_close_1 l_streamUtil l_outputStream)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "create" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_unzip_3) (cl-defgeneric jm_unzip_3 (this p1 p2 p3)))
(cl-defmethod jm_unzip_3 ((this ZipFileUtil) l_path l_zipFile l_fileName)
  (let (l_buffer l_inputStream l_zipEntry l_stringBuffer l_fileUtil l_entryName l_entryFile l_dataOutputStream)
    (cl-block jreturn
        (setf l_buffer (JR.tagArray "B" (JR.newArray 0 16384)))
        (setf l_inputStream nil)
        (unwind-protect (progn
            (setf l_inputStream (ZipInputStream.jnew_1 (AbFileInputStream.jm_createFromAbFile_1 l_zipFile)))
            (setf l_zipEntry nil)
            (setf l_stringBuffer (StringMaker.jnew_0))
            (setf l_fileUtil (FileUtil.jm_getInstance_0))
            (cl-block jbreak (while (not (null (setf l_zipEntry (jm_getNextEntry_0 l_inputStream))))
                    (cl-block jcontinue
                (setf l_entryName (jm_getName_0 l_zipEntry))
                (if (jm_isDirectory_0 l_zipEntry)
                    (progn
                    nil)
                    (progn
                    (setf l_entryFile (AbFile.jm_createAbFile_1 (JR.concat l_path l_entryName)))
                    (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                    (jm_append_1 l_stringBuffer "ZipEntry Name: ")
                    (jm_append_1 l_stringBuffer l_entryName)
                    (jm_append_1 l_stringBuffer " isFile: ")
                    (jm_appendboolean_1 l_stringBuffer (jm_isFile_0 l_entryFile))
                    (jm_append_1 l_stringBuffer " isDirectory: ")
                    (jm_appendboolean_1 l_stringBuffer (jm_isDirectory_0 l_entryFile))
                    (jm_append_1 l_stringBuffer " getParent: ")
                    (jm_append_1 l_stringBuffer (jm_getParent_0 l_entryFile))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "unzip")
                    (setf l_dataOutputStream (jm_getInstanceForAbFile_1 (DataOutputStreamFactory.jm_getInstance_0) l_entryFile))
                    (jm_write_3 l_fileUtil l_inputStream l_dataOutputStream l_buffer)))
                (jm_closeEntry_0 l_inputStream)))))
            (progn
            (jm_close_1 (StreamUtil.jm_getInstance_0) l_inputStream))))))


(JR.classPackage "ZipFileUtil" "org.allbinary.logic.io.file.zip")

