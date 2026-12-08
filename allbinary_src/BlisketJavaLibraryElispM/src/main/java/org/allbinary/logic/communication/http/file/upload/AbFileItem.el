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

(defclass AbFileItem (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_name :initform nil)
   (f_fieldName :initform nil)
   (f_byteArray :initform nil)))

(JR.registerInterfaces (quote AbFileItem) (quote (FileItem )))

    
(defun AbFileItem.jnew_3 (l_name l_fieldName l_byteArray)
  (let ((this (make-instance 'AbFileItem)))
    (AbFileItem.jinit_3 this l_name l_fieldName l_byteArray)
    this))

(defun AbFileItem.jinit_3 (this l_name l_fieldName l_byteArray)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_fieldName) l_fieldName)
        (setf (JR.lexicalField this 'f_byteArray) l_byteArray)))
  this)

    
(unless (fboundp 'jm_getInputStream_0) (cl-defgeneric jm_getInputStream_0 (this)))
(cl-defmethod jm_getInputStream_0 ((this AbFileItem))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "IOException" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_getContentType_0) (cl-defgeneric jm_getContentType_0 (this)))
(cl-defmethod jm_getContentType_0 ((this AbFileItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this AbFileItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_isInMemory_0) (cl-defgeneric jm_isInMemory_0 (this)))
(cl-defmethod jm_isInMemory_0 ((this AbFileItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this AbFileItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i64 (length (JR.lexicalField this 'f_byteArray)))))))

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this AbFileItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_byteArray)))))

    
(unless (fboundp 'jm_getString_1) (cl-defgeneric jm_getString_1 (this p1)))
(cl-defmethod jm_getString_1 ((this AbFileItem) l_encoding)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.fromChars (JR.lexicalField this 'f_byteArray) l_encoding)))))

    
(unless (fboundp 'jm_getString_0) (cl-defgeneric jm_getString_0 (this)))
(cl-defmethod jm_getString_0 ((this AbFileItem))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (jm_getString_1 (FileItemUtil.jm_getInstance_0) (JR.lexicalField this 'f_byteArray)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getString" l_e)))
            (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(JR.defmethod jm_write_1 ((this AbFileItem) l_file)
  (JR.overload (list
    (list (lambda ( l_file) 
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED)))))) (list "L:File"))
    (list (lambda ( l_file) 
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED)))))) (list "L:AbFile"))) l_file))

    
    
(unless (fboundp 'jm_delete_0) (cl-defgeneric jm_delete_0 (this)))
(cl-defmethod jm_delete_0 ((this AbFileItem))
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED) "delete()"))))

    
(unless (fboundp 'jm_getFieldName_0) (cl-defgeneric jm_getFieldName_0 (this)))
(cl-defmethod jm_getFieldName_0 ((this AbFileItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_fieldName)))))

    
(unless (fboundp 'jm_setFieldName_1) (cl-defgeneric jm_setFieldName_1 (this p1)))
(cl-defmethod jm_setFieldName_1 ((this AbFileItem) l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_fieldName) l_name))))

    
(unless (fboundp 'jm_isFormField_0) (cl-defgeneric jm_isFormField_0 (this)))
(cl-defmethod jm_isFormField_0 ((this AbFileItem))
  (let ()
    (cl-block jreturn
        (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_fieldName))
            (progn
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t))))))

    
(unless (fboundp 'jm_setFormField_1) (cl-defgeneric jm_setFormField_1 (this p1)))
(cl-defmethod jm_setFormField_1 ((this AbFileItem) l_state)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getOutputStream_0) (cl-defgeneric jm_getOutputStream_0 (this)))
(cl-defmethod jm_getOutputStream_0 ((this AbFileItem))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "IOException" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_getHeaders_0) (cl-defgeneric jm_getHeaders_0 (this)))
(cl-defmethod jm_getHeaders_0 ((this AbFileItem))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_setHeaders_1) (cl-defgeneric jm_setHeaders_1 (this p1)))
(cl-defmethod jm_setHeaders_1 ((this AbFileItem) l_fih)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))
(JR.inheritStatics "AbFileItem" "FileItem")


(JR.classPackage "AbFileItem" "org.allbinary.logic.communication.http.file.upload")

