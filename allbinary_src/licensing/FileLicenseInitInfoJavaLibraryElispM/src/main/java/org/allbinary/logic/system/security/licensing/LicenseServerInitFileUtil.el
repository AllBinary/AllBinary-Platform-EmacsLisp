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
;;;; package org.allbinary.logic.system.security.licensing

(defclass LicenseServerInitFileUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_NULL_OUTPUT_STREAM :initform nil)))

(defun LicenseServerInitFileUtil.jnew_0 ()
  (let ((this (make-instance 'LicenseServerInitFileUtil)))
    (LicenseServerInitFileUtil.jinit_0 this)
    this))

(defun LicenseServerInitFileUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_NULL_OUTPUT_STREAM) (SimpleFileUtil.jm_nullOutputStream_0))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this LicenseServerInitFileUtil))
  (let (l_filePath)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_filePath (slot-value (LicenseInitInfoUtil.jm_getInstance_0) 'f_INITFILENAME))
            (jm_setFilePath_1 (LicenseInitInfoUtil.jm_getInstance_0) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (if (jm_isFile_1 (FileFactory.jm_getInstance_0) l_filePath)
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Using Existing License File" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT)))
                (progn
                (jm_write_0 this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_write_0) (cl-defgeneric jm_write_0 (this)))
(cl-defmethod jm_write_0 ((this LicenseServerInitFileUtil))
  (let (l_fileOutputStream l_resourceUtil l_filePath l_inputStream l_fileStreamFactory l_b l_index)
    (cl-block jreturn
        (setf l_fileOutputStream (JR.lexicalField this 'f_NULL_OUTPUT_STREAM))
        (unwind-protect (condition-case jcaught (progn
            (setf l_resourceUtil (ResourceUtil.jm_getInstance_0))
            (setf l_filePath (slot-value (LicenseInitInfoUtil.jm_getInstance_0) 'f_INITFILENAME))
            (setf l_inputStream (jm_getResourceAsStream_1 l_resourceUtil l_filePath))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Writing Default License File" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))
            (setf l_fileStreamFactory (FileStreamFactory.jm_getInstance_0))
            (setf l_fileOutputStream (jm_getFileOutputStreamInstance_2 l_fileStreamFactory (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) l_filePath))
            (setf l_b 0)
            (setf l_index 0)
            (cl-block jbreak (while t
                    (cl-block jcontinue
                (setf l_b (jm_read_0 l_inputStream))
                (if (= l_b (JR.i32 (- 1)))
                    (progn
                    (cl-return-from jbreak)))
                (jm_write_1 l_fileOutputStream l_b)
                (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Wrote Bytes: " (JR.str l_index)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))
            (jm_flush_0 l_fileOutputStream)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (jm_close_1 (StreamUtil.jm_getInstance_0) l_fileOutputStream))))))


(JR.classPackage "LicenseServerInitFileUtil" "org.allbinary.logic.system.security.licensing")

