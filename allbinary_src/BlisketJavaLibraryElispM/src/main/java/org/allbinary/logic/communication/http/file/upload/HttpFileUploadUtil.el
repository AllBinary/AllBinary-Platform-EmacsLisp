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
;;;; package org.allbinary.logic.communication.http.file.upload

(defclass HttpFileUploadUtil (JObject)
  ((f_logUtil :initform nil)))

(defvar HttpFileUploadUtil.jcell_instance :jnone)
(defun HttpFileUploadUtil.jstatic_instance ()
  (when (eq HttpFileUploadUtil.jcell_instance :jnone) (setq HttpFileUploadUtil.jcell_instance nil) (setq HttpFileUploadUtil.jcell_instance (HttpFileUploadUtil.jnew_0)))
  HttpFileUploadUtil.jcell_instance)
(defun HttpFileUploadUtil.jset_instance (value) (setq HttpFileUploadUtil.jcell_instance value))
(gv-define-simple-setter HttpFileUploadUtil.jstatic_instance HttpFileUploadUtil.jset_instance)

    
(defun HttpFileUploadUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HttpFileUploadUtil.jstatic_instance)))))

    
(defun HttpFileUploadUtil.jnew_0 ()
  (let ((this (make-instance 'HttpFileUploadUtil)))
    (HttpFileUploadUtil.jinit_0 this)
    this))

(defun HttpFileUploadUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_isValid_1) (cl-defgeneric jm_isValid_1 (this p1)))
(cl-defmethod jm_isValid_1 ((this HttpFileUploadUtil) l_anyType)
  (let ()
    (cl-block jreturn
        (if (and (not (null l_anyType)) (not (stringp l_anyType)))
            (progn
            (if (JR.instanceOf l_anyType 'FileItem)
                (progn
                (cl-return-from jreturn t))
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat "Object Not Instance Of FileItem but is: " (ClassUtil.jm_viewAll_2 l_anyType (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE)))))))))
        (cl-return-from jreturn nil))))

    
(defun HttpFileUploadUtil.jm_log_1__1 (l_fileItem)
  (let (l_logUtil l_stringBuffer l_commonSeps)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (jm_append_1 l_stringBuffer "FileItem Log:")
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer "Content Type:")
        (jm_append_1 l_stringBuffer (jm_getContentType_0 l_fileItem))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer "Field Name:")
        (jm_append_1 l_stringBuffer (jm_getFieldName_0 l_fileItem))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer "Name:")
        (jm_append_1 l_stringBuffer (jm_getName_0 l_fileItem))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer "Size:")
        (jm_append_1 l_stringBuffer " Not Calculated Yet")
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTP))
            (progn
            (jm_putF_3 l_logUtil (jm_toString_0 l_stringBuffer) (HttpFileUploadUtil.jm_getInstance_0) "log()"))))))

    
(defun HttpFileUploadUtil.jm_log_1__2 (l_fileItem)
  (let (l_logUtil l_stringBuffer l_commonSeps)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (jm_append_1 l_stringBuffer "FileItem Log:")
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer "Content Type:")
        (jm_append_1 l_stringBuffer (jm_getContentType_0 l_fileItem))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer "Field Name:")
        (jm_append_1 l_stringBuffer (jm_getFieldName_0 l_fileItem))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer "Name:")
        (jm_append_1 l_stringBuffer (jm_getName_0 l_fileItem))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer "Size:")
        (jm_appendlong_1 l_stringBuffer (JR.i64 (jm_getSize_0 l_fileItem)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
            (progn
            (jm_putF_3 l_logUtil (jm_toString_0 l_stringBuffer) (HttpFileUploadUtil.jm_getInstance_0) "log()"))))))

(defun HttpFileUploadUtil.jm_log_1 (l_fileItem)
  (JR.overload (list
    (list (function HttpFileUploadUtil.jm_log_1__1) (list "L:FileItemStream"))
    (list (function HttpFileUploadUtil.jm_log_1__2) (list "L:FileItem"))) l_fileItem))


(JR.classPackage "HttpFileUploadUtil" "org.allbinary.logic.communication.http.file.upload")

