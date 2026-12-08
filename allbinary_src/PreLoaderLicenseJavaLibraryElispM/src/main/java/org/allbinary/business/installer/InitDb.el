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
;;;; package org.allbinary.business.installer

;Warning you must have sql root access
(defclass InitDb (JObject)
  ((f_anyType :initform nil)
   (f_METHOD_CALL_GET_HOST_NAME :initform nil)
   (f_METHOD_CALL_ADD_USERS :initform nil)
   (f_METHOD_CALL_ADD_DATABASES :initform nil)
   (f_METHOD_CALL_ADD_TABLES :initform nil)
   (f_METHOD_CALL_TEMP_MAIN_PATH :initform nil)
   (f_METHOD_CALL_MAIN_PATH :initform nil)))

    
(defun InitDb.jnew_0 ()
  (let ((this (make-instance 'InitDb)))
    (InitDb.jinit_0 this)
    this))

(defun InitDb.jinit_0 (this)
    
    (setf (slot-value this 'f_METHOD_CALL_GET_HOST_NAME) "getHostName")
    (setf (slot-value this 'f_METHOD_CALL_ADD_USERS) "addUsers")
    (setf (slot-value this 'f_METHOD_CALL_ADD_DATABASES) "addDatabases")
    (setf (slot-value this 'f_METHOD_CALL_ADD_TABLES) "addTables")
    (setf (slot-value this 'f_METHOD_CALL_TEMP_MAIN_PATH) "useTemporaryMainPath")
    (setf (slot-value this 'f_METHOD_CALL_MAIN_PATH) "useNormalMainPath")
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun InitDb.jnew_1 (l_dbConnectionInfo)
  (let ((this (make-instance 'InitDb)))
    (InitDb.jinit_1 this l_dbConnectionInfo)
    this))

(defun InitDb.jinit_1 (this l_dbConnectionInfo)
    
    (setf (slot-value this 'f_METHOD_CALL_GET_HOST_NAME) "getHostName")
    (setf (slot-value this 'f_METHOD_CALL_ADD_USERS) "addUsers")
    (setf (slot-value this 'f_METHOD_CALL_ADD_DATABASES) "addDatabases")
    (setf (slot-value this 'f_METHOD_CALL_ADD_TABLES) "addTables")
    (setf (slot-value this 'f_METHOD_CALL_TEMP_MAIN_PATH) "useTemporaryMainPath")
    (setf (slot-value this 'f_METHOD_CALL_MAIN_PATH) "useNormalMainPath")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_setHelper_1) (cl-defgeneric jm_setHelper_1 (this p1)))
(cl-defmethod jm_setHelper_1 ((this InitDb) l_anyType)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_anyType) l_anyType))))

    
(unless (fboundp 'jm_getHelper_0) (cl-defgeneric jm_getHelper_0 (this)))
(cl-defmethod jm_getHelper_0 ((this InitDb))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_anyType)))))

    
(unless (fboundp 'jm_getHostName_0) (cl-defgeneric jm_getHostName_0 (this)))
(cl-defmethod jm_getHostName_0 ((this InitDb))
  (let (l_dynamicClass l_method l_result)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_dynamicClass (JR.className (JR.lexicalField this 'f_anyType)))
            (setf l_method (jm_getMethod_2 l_dynamicClass (JR.lexicalField this 'f_METHOD_CALL_GET_HOST_NAME) nil))
            (setf l_result (jm_invoke_2 l_method (JR.lexicalField this 'f_anyType) nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addUsers_0) (cl-defgeneric jm_addUsers_0 (this)))
(cl-defmethod jm_addUsers_0 ((this InitDb))
  (let (l_dynamicClass l_method l_result)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_dynamicClass (JR.className (JR.lexicalField this 'f_anyType)))
            (setf l_method (jm_getMethod_2 l_dynamicClass (JR.lexicalField this 'f_METHOD_CALL_ADD_USERS) nil))
            (setf l_result (jm_invoke_2 l_method (JR.lexicalField this 'f_anyType) nil))
            (cl-return-from jreturn (jm_booleanValue_0 l_result))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addDatabases_0) (cl-defgeneric jm_addDatabases_0 (this)))
(cl-defmethod jm_addDatabases_0 ((this InitDb))
  (let (l_dynamicClass l_method l_result)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_dynamicClass (JR.className (JR.lexicalField this 'f_anyType)))
            (setf l_method (jm_getMethod_2 l_dynamicClass (JR.lexicalField this 'f_METHOD_CALL_ADD_DATABASES) nil))
            (setf l_result (jm_invoke_2 l_method (JR.lexicalField this 'f_anyType) nil))
            (cl-return-from jreturn (jm_booleanValue_0 l_result))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addTables_0) (cl-defgeneric jm_addTables_0 (this)))
(cl-defmethod jm_addTables_0 ((this InitDb))
  (let (l_dynamicClass l_method l_result)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_dynamicClass (JR.className (JR.lexicalField this 'f_anyType)))
            (setf l_method (jm_getMethod_2 l_dynamicClass (JR.lexicalField this 'f_METHOD_CALL_ADD_TABLES) nil))
            (setf l_result (jm_invoke_2 l_method (JR.lexicalField this 'f_anyType) nil))
            (cl-return-from jreturn (jm_booleanValue_0 l_result))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_useTemporaryMainPath_0) (cl-defgeneric jm_useTemporaryMainPath_0 (this)))
(cl-defmethod jm_useTemporaryMainPath_0 ((this InitDb))
  (let (l_dynamicClass l_method l_result)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_dynamicClass (JR.className (JR.lexicalField this 'f_anyType)))
            (setf l_method (jm_getMethod_2 l_dynamicClass (JR.lexicalField this 'f_METHOD_CALL_TEMP_MAIN_PATH) nil))
            (setf l_result (jm_invoke_2 l_method (JR.lexicalField this 'f_anyType) nil))
            (cl-return-from jreturn (jm_booleanValue_0 l_result))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_useNormalMainPath_0) (cl-defgeneric jm_useNormalMainPath_0 (this)))
(cl-defmethod jm_useNormalMainPath_0 ((this InitDb))
  (let (l_dynamicClass l_method l_result)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_dynamicClass (JR.className (JR.lexicalField this 'f_anyType)))
            (setf l_method (jm_getMethod_2 l_dynamicClass (JR.lexicalField this 'f_METHOD_CALL_MAIN_PATH) nil))
            (setf l_result (jm_invoke_2 l_method (JR.lexicalField this 'f_anyType) nil))
            (cl-return-from jreturn (jm_booleanValue_0 l_result))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "InitDb" "org.allbinary.business.installer")

