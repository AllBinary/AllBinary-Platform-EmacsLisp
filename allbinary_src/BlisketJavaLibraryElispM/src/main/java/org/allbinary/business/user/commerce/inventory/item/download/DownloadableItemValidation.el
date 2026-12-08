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
;;;; package org.allbinary.business.user.commerce.inventory.item.download

(defclass DownloadableItemValidation (Validation)
  ((f_logUtil :initform nil)
   (f_downloadableItem :initform nil)))

    
(defun DownloadableItemValidation.jnew_1 (l_downloadableItem)
  (let ((this (make-instance 'DownloadableItemValidation)))
    (DownloadableItemValidation.jinit_1 this l_downloadableItem)
    this))

(defun DownloadableItemValidation.jinit_1 (this l_downloadableItem)
  (JR.superInit "Validation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_downloadableItem) l_downloadableItem)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this DownloadableItemValidation))
  (let (l_size)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (or (or (null (jm_getId_0 (JR.lexicalField this 'f_downloadableItem))) (< (jm_length_0 (jm_getId_0 (JR.lexicalField this 'f_downloadableItem))) 1)) (> (jm_length_0 (jm_getId_0 (JR.lexicalField this 'f_downloadableItem))) (AbSqlData.jstatic_MAXNUM)))
                (progn
                (cl-return-from jreturn nil)))
            (if (and (not (null (jm_getId_0 (JR.lexicalField this 'f_downloadableItem)))) (not (jm_isNumber_1 (StringValidationUtil.jm_getInstance_0) (jm_getId_0 (JR.lexicalField this 'f_downloadableItem)))))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getSystem_0 (JR.lexicalField this 'f_downloadableItem))) (< (jm_length_0 (jm_getSystem_0 (JR.lexicalField this 'f_downloadableItem))) 1)) (> (jm_length_0 (jm_getSystem_0 (JR.lexicalField this 'f_downloadableItem))) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getPlatform_0 (JR.lexicalField this 'f_downloadableItem))) (< (jm_length_0 (jm_getPlatform_0 (JR.lexicalField this 'f_downloadableItem))) 1)) (> (jm_length_0 (jm_getPlatform_0 (JR.lexicalField this 'f_downloadableItem))) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getSpecialName_0 (JR.lexicalField this 'f_downloadableItem))) (< (jm_length_0 (jm_getSpecialName_0 (JR.lexicalField this 'f_downloadableItem))) 0)) (> (jm_length_0 (jm_getSpecialName_0 (JR.lexicalField this 'f_downloadableItem))) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getVersion_0 (JR.lexicalField this 'f_downloadableItem))) (< (jm_length_0 (jm_getVersion_0 (JR.lexicalField this 'f_downloadableItem))) 1)) (> (jm_length_0 (jm_getVersion_0 (JR.lexicalField this 'f_downloadableItem))) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (cl-return-from jreturn nil)))
            (if (or (or (null (jm_getChanges_0 (JR.lexicalField this 'f_downloadableItem))) (< (jm_length_0 (jm_getChanges_0 (JR.lexicalField this 'f_downloadableItem))) 1)) (> (jm_length_0 (jm_getChanges_0 (JR.lexicalField this 'f_downloadableItem))) (AbSqlData.jstatic_MAXBLOB)))
                (progn
                (cl-return-from jreturn nil)))
            (if (null (jm_getSize_0 (JR.lexicalField this 'f_downloadableItem)))
                (progn
                (cl-return-from jreturn nil))
                (progn
                (setf l_size (JR.toString (jm_getSize_0 (JR.lexicalField this 'f_downloadableItem))))
                (if (or (< (length l_size) 1) (> (length l_size) (AbSqlData.jstatic_MAXNUM)))
                    (progn
                    (cl-return-from jreturn nil)))))
            (if (null (jm_getValidTime_0 (JR.lexicalField this 'f_downloadableItem)))
                (progn
                (cl-return-from jreturn nil))
                (progn
                (setf l_size (JR.toString (jm_getValidTime_0 (JR.lexicalField this 'f_downloadableItem))))
                (if (or (< (length l_size) 1) (> (length l_size) (AbSqlData.jstatic_MAXNUM)))
                    (progn
                    (cl-return-from jreturn nil)))))
            (if (null (jm_getRetries_0 (JR.lexicalField this 'f_downloadableItem)))
                (progn
                (cl-return-from jreturn nil))
                (progn
                (setf l_size (JR.toString (jm_getRetries_0 (JR.lexicalField this 'f_downloadableItem))))
                (if (or (< (length l_size) 1) (> (length l_size) (AbSqlData.jstatic_MAXNUM)))
                    (progn
                    (cl-return-from jreturn nil)))))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate form" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this DownloadableItemValidation))
  (let (l_stringBuffer l_size)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (if (or (or (null (jm_getId_0 (JR.lexicalField this 'f_downloadableItem))) (< (jm_length_0 (jm_getId_0 (JR.lexicalField this 'f_downloadableItem))) 1)) (> (jm_length_0 (jm_getId_0 (JR.lexicalField this 'f_downloadableItem))) (AbSqlData.jstatic_MAXNUM)))
                (progn
                (jm_append_1 l_stringBuffer "Id is invalid. Must be number < ")
                (jm_appendint_1 l_stringBuffer (AbSqlData.jstatic_MAXNUM))
                (jm_append_1 l_stringBuffer " and > 0 digits.<br/>")))
            (if (and (not (null (jm_getId_0 (JR.lexicalField this 'f_downloadableItem)))) (not (jm_isNumber_1 (StringValidationUtil.jm_getInstance_0) (jm_getId_0 (JR.lexicalField this 'f_downloadableItem)))))
                (progn
                (jm_append_1 l_stringBuffer "Id is invalid. Must be > 0.<br/>")))
            (if (or (or (null (jm_getSystem_0 (JR.lexicalField this 'f_downloadableItem))) (< (jm_length_0 (jm_getSystem_0 (JR.lexicalField this 'f_downloadableItem))) 1)) (> (jm_length_0 (jm_getSystem_0 (JR.lexicalField this 'f_downloadableItem))) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (jm_append_1 l_stringBuffer "System value is invalid. Must be < ")
                (jm_appendint_1 l_stringBuffer (AbSqlData.jstatic_MAXSTRING))
                (jm_append_1 l_stringBuffer " and > 0 characters long.<br/>")))
            (if (or (or (null (jm_getPlatform_0 (JR.lexicalField this 'f_downloadableItem))) (< (jm_length_0 (jm_getPlatform_0 (JR.lexicalField this 'f_downloadableItem))) 1)) (> (jm_length_0 (jm_getPlatform_0 (JR.lexicalField this 'f_downloadableItem))) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (jm_append_1 l_stringBuffer "Platform value is invalid. Must be < ")
                (jm_appendint_1 l_stringBuffer (AbSqlData.jstatic_MAXSTRING))
                (jm_append_1 l_stringBuffer " and > 0 characters long.<br/>")))
            (if (or (or (null (jm_getSpecialName_0 (JR.lexicalField this 'f_downloadableItem))) (< (jm_length_0 (jm_getSpecialName_0 (JR.lexicalField this 'f_downloadableItem))) 0)) (> (jm_length_0 (jm_getSpecialName_0 (JR.lexicalField this 'f_downloadableItem))) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (jm_append_1 l_stringBuffer "Special Name value is invalid. Must be < ")
                (jm_appendint_1 l_stringBuffer (AbSqlData.jstatic_MAXSTRING))
                (jm_append_1 l_stringBuffer " and > 0 characters long.<br/>")))
            (if (or (or (null (jm_getVersion_0 (JR.lexicalField this 'f_downloadableItem))) (< (jm_length_0 (jm_getVersion_0 (JR.lexicalField this 'f_downloadableItem))) 1)) (> (jm_length_0 (jm_getVersion_0 (JR.lexicalField this 'f_downloadableItem))) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (jm_append_1 l_stringBuffer "Version value is invalid. Must be < ")
                (jm_appendint_1 l_stringBuffer (AbSqlData.jstatic_MAXSTRING))
                (jm_append_1 l_stringBuffer " and > 0 characters long.<br/>")))
            (if (or (or (null (jm_getChanges_0 (JR.lexicalField this 'f_downloadableItem))) (< (jm_length_0 (jm_getChanges_0 (JR.lexicalField this 'f_downloadableItem))) 0)) (> (jm_length_0 (jm_getChanges_0 (JR.lexicalField this 'f_downloadableItem))) (AbSqlData.jstatic_MAXBLOB)))
                (progn
                (jm_append_1 l_stringBuffer "Changes value is invalid. Must be < ")
                (jm_appendint_1 l_stringBuffer (AbSqlData.jstatic_MAXBLOB))
                (jm_append_1 l_stringBuffer " and >= 0 characters long.<br/>")))
            (if (null (jm_getSize_0 (JR.lexicalField this 'f_downloadableItem)))
                (progn
                (jm_append_1 l_stringBuffer "File Size is null"))
                (progn
                (setf l_size (JR.toString (jm_getSize_0 (JR.lexicalField this 'f_downloadableItem))))
                (if (or (< (length l_size) 1) (> (length l_size) (AbSqlData.jstatic_MAXNUM)))
                    (progn
                    (jm_append_1 l_stringBuffer "File Size is invalid. Must be number < ")
                    (jm_appendint_1 l_stringBuffer (AbSqlData.jstatic_MAXNUM))
                    (jm_append_1 l_stringBuffer " and > 0 digits.<br/>")))))
            (if (null (jm_getValidTime_0 (JR.lexicalField this 'f_downloadableItem)))
                (progn
                (jm_append_1 l_stringBuffer "Valid Time is null"))
                (progn
                (setf l_size (JR.toString (jm_getValidTime_0 (JR.lexicalField this 'f_downloadableItem))))
                (if (or (< (length l_size) 1) (> (length l_size) (AbSqlData.jstatic_MAXNUM)))
                    (progn
                    (jm_append_1 l_stringBuffer "Valid Time is invalid. Must be number < ")
                    (jm_appendint_1 l_stringBuffer (AbSqlData.jstatic_MAXNUM))
                    (jm_append_1 l_stringBuffer " and > 0 digits.<br/>")))))
            (if (null (jm_getRetries_0 (JR.lexicalField this 'f_downloadableItem)))
                (progn
                (jm_append_1 l_stringBuffer "Retries is null"))
                (progn
                (setf l_size (JR.toString (jm_getRetries_0 (JR.lexicalField this 'f_downloadableItem))))
                (if (or (< (length l_size) 1) (> (length l_size) (AbSqlData.jstatic_MAXNUM)))
                    (progn
                    (jm_append_1 l_stringBuffer "Retries is invalid. Must be number < ")
                    (jm_appendint_1 l_stringBuffer (AbSqlData.jstatic_MAXNUM))
                    (jm_append_1 l_stringBuffer " and > 0 digits.<br/>")))))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Validating Form"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this DownloadableItemValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this DownloadableItemValidation) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil)))))
(JR.inheritStatics "DownloadableItemValidation" "Validation")


(JR.classPackage "DownloadableItemValidation" "org.allbinary.business.user.commerce.inventory.item.download")

