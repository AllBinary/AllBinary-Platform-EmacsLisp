;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.apache.commons.fileupload

(defclass FileItemUtil (JObject)
  ((f_logUtil :initform nil)
   (f_DEFAULT_CHARSET :initform nil)))

(defvar FileItemUtil.jcell_instance :jnone)
(defun FileItemUtil.jstatic_instance ()
  (when (eq FileItemUtil.jcell_instance :jnone) (setq FileItemUtil.jcell_instance nil) (setq FileItemUtil.jcell_instance (FileItemUtil.jnew_0)))
  FileItemUtil.jcell_instance)
(defun FileItemUtil.jset_instance (value) (setq FileItemUtil.jcell_instance value))
(gv-define-simple-setter FileItemUtil.jstatic_instance FileItemUtil.jset_instance)

(defun FileItemUtil.jnew_0 ()
  (let ((this (make-instance 'FileItemUtil)))
    (FileItemUtil.jinit_0 this)
    this))

(defun FileItemUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_DEFAULT_CHARSET) "ISO-8859-1")
  this)

    
(defun FileItemUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FileItemUtil.jstatic_instance)))))

    
(JR.defmethod jm_getString_1 ((this FileItemUtil) l_byteArray)
  (JR.overload (list
    (list (lambda ( l_byteArray) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.fromChars l_byteArray (JR.lexicalField this 'f_DEFAULT_CHARSET)))))) (list "[B"))
    (list (lambda ( l_fileItem) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.fromChars (jm_getBytes_1 this l_fileItem) (JR.lexicalField this 'f_DEFAULT_CHARSET)))))) (list "L:FileItemStream"))) l_byteArray))

    
    
(unless (fboundp 'jm_getBytes_1) (cl-defgeneric jm_getBytes_1 (this p1)))
(cl-defmethod jm_getBytes_1 ((this FileItemUtil) l_fileItem)
  (let (l_streamUtil l_inputStream l_outputStream l_stringBuffer)
    (cl-block jreturn
        (setf l_streamUtil (StreamUtil.jm_getInstance_0))
        (setf l_inputStream nil)
        (setf l_outputStream nil)
        (unwind-protect (progn
            (setf l_inputStream (jm_openStream_0 l_fileItem))
            (setf l_outputStream (ByteArrayOutputStream.jnew_0))
            (if (jm_isFormField_0 l_fileItem)
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "FileItemStream FieldName: " (JR.str (jm_getFieldName_0 l_fileItem))) this "write()"))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Uploaded File FieldName: ")
                (jm_append_1 l_stringBuffer (jm_getFieldName_0 l_fileItem))
                (jm_append_1 l_stringBuffer " name = ")
                (jm_append_1 l_stringBuffer (jm_getName_0 l_fileItem))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "write()")))
            (setf l_outputStream (jm_get_3 l_streamUtil l_inputStream l_outputStream (JR.tagArray "B" (JR.newArray 0 16384))))
            (cl-return-from jreturn (jm_toByteArray_0 l_outputStream)))
            (progn
            (jm_close_1 l_streamUtil l_outputStream)
            (jm_close_1 l_streamUtil l_inputStream))))))

    
(unless (fboundp 'jm_write_2) (cl-defgeneric jm_write_2 (this p1 p2)))
(cl-defmethod jm_write_2 ((this FileItemUtil) l_fileItem l_file)
  (let ()
    (cl-block jreturn
        (jm_write_1 l_fileItem (AbFileNativeUtil.jm_get_1 l_file)))))


(JR.classPackage "FileItemUtil" "org.apache.commons.fileupload")

