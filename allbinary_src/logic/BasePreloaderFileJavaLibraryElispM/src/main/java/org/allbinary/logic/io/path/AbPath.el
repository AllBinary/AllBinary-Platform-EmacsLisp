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
;;;; package org.allbinary.logic.io.path

(defclass AbPath (JObject)
  ((f_commonSeps :initform nil)
   (f_abPathData :initform nil)
   (f_abPathUtil :initform nil)
   (f_EMPTY_STRING :initform nil)
   (f_schema :initform nil)
   (f_path :initform nil)
   (f_nameP :initform nil)
   (f_hasSchemaP :initform nil)
   (f_numberOfSeps :initform 0)))

(defvar AbPath.jcell_NETWORK_SEP :jnone)
(defun AbPath.jstatic_NETWORK_SEP ()
  (when (eq AbPath.jcell_NETWORK_SEP :jnone) (setq AbPath.jcell_NETWORK_SEP nil) (setq AbPath.jcell_NETWORK_SEP ":/"))
  AbPath.jcell_NETWORK_SEP)
(defun AbPath.jset_NETWORK_SEP (value) (setq AbPath.jcell_NETWORK_SEP value))
(gv-define-simple-setter AbPath.jstatic_NETWORK_SEP AbPath.jset_NETWORK_SEP)

    
(defun AbPath.jm_createAbPath_0 ()
  (let (l_EMPTY_STRING)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_EMPTY_STRING (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (cl-return-from jreturn (AbPath.jnew_2 l_EMPTY_STRING l_EMPTY_STRING))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_ex (JR.caught jcaught)))
            (JR.throw (JR.newException "RuntimeException")))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun AbPath.jnew_2 (l_aPath l_name)
  (let ((this (make-instance 'AbPath)))
    (AbPath.jinit_2 this l_aPath l_name)
    this))

(defun AbPath.jinit_2 (this l_aPath l_name)
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_abPathData) (AbPathData.jm_getInstance_0))
    (setf (slot-value this 'f_abPathUtil) (PathUtil.jm_getInstance_0))
    (setf (slot-value this 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_schema) (JR.lexicalField this 'f_EMPTY_STRING))
    (setf (slot-value this 'f_path) (JR.lexicalField this 'f_EMPTY_STRING))
    (setf (slot-value this 'f_nameP) (JR.lexicalField this 'f_EMPTY_STRING))
    (setf (slot-value this 'f_hasSchemaP) nil)
    (setf (slot-value this 'f_numberOfSeps) 0)
  (let (l_stringValidationUtil)
    (cl-block jreturn
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (if (not (jm_isEmpty_1 l_stringValidationUtil l_aPath))
            (progn
            (setf (JR.lexicalField this 'f_schema) (jm_getSchema_1 this l_aPath))
            (setf (JR.lexicalField this 'f_nameP) l_name)
            (setf (JR.lexicalField this 'f_path) (jm_adjustEnd_1 (JR.lexicalField this 'f_abPathUtil) (jm_adjust_1 (JR.lexicalField this 'f_abPathUtil) (jm_getPathFromPath_1 this l_aPath)))))
            (progn
            (jm_init_0 this)
            (if (not (jm_isEmpty_1 l_stringValidationUtil l_name))
                (progn
                (setf (JR.lexicalField this 'f_nameP) l_name)))))))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this AbPath))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_schema) (JR.lexicalField this 'f_EMPTY_STRING))
        (jm_setPath_1 this (slot-value (JR.lexicalField this 'f_abPathData) 'f_SEPARATOR))
        (setf (JR.lexicalField this 'f_nameP) (JR.lexicalField this 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_getSchema_1) (cl-defgeneric jm_getSchema_1 (this p1)))
(cl-defmethod jm_getSchema_1 ((this AbPath) l_aPath)
  (let (l_beginIndex)
    (cl-block jreturn
        (setf l_beginIndex (JR.indexOf l_aPath (slot-value (JR.lexicalField this 'f_commonSeps) 'f_COLON)))
        (if (>= l_beginIndex 0)
            (progn
            (setf (JR.lexicalField this 'f_hasSchemaP) t)
            (cl-return-from jreturn (JR.substring l_aPath 0 l_beginIndex))))
        (setf (JR.lexicalField this 'f_hasSchemaP) nil)
        (cl-return-from jreturn (JR.lexicalField this 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_hasSchema_0) (cl-defgeneric jm_hasSchema_0 (this)))
(cl-defmethod jm_hasSchema_0 ((this AbPath))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_hasSchemaP)))))

    
(unless (fboundp 'jm_getPathFromPath_1) (cl-defgeneric jm_getPathFromPath_1 (this p1)))
(cl-defmethod jm_getPathFromPath_1 ((this AbPath) l_aPath)
  (let (l_filePathData l_tempPath l_beginIndex)
    (cl-block jreturn
        (setf l_filePathData (FilePathData.jm_getInstance_0))
        (setf l_tempPath l_aPath)
        (if (not (jm_hasSchema_0 this))
            (progn
            (setf l_tempPath (jm_adjustStart_1 (JR.lexicalField this 'f_abPathUtil) l_tempPath)))
            (progn
            (setf l_beginIndex (JR.indexOf l_tempPath (slot-value (JR.lexicalField this 'f_commonSeps) 'f_COLON)))
            (if (>= l_beginIndex 0)
                (progn
                (setf l_beginIndex (JR.i32 (+ l_beginIndex 1)))
                (cl-block jbreak (while (or (= (JR.charAt l_tempPath l_beginIndex) (slot-value (JR.lexicalField this 'f_abPathData) 'f_SEPARATORCHAR)) (= (JR.charAt l_tempPath l_beginIndex) (slot-value l_filePathData 'f_SEPARATORCHAR)))
                        (cl-block jcontinue
                    (setf l_beginIndex (JR.i32 (+ l_beginIndex 1)))
                    (setf (JR.lexicalField this 'f_numberOfSeps) (JR.i32 (+ (JR.lexicalField this 'f_numberOfSeps) 1)))
                    (if (> (JR.lexicalField this 'f_numberOfSeps) 2)
                        (progn
                        (JR.throw (JR.newException "Exception" "Should Not Have More Than Two Seps")))))))
                (setf l_tempPath (JR.substring l_tempPath l_beginIndex (length l_tempPath)))))))
        (cl-return-from jreturn l_tempPath))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this AbPath) l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_nameP) l_name))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this AbPath))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_nameP)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this AbPath))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (if (jm_hasSchema_0 this)
            (progn
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_schema))
            (jm_append_1 l_stringBuffer (AbPath.jstatic_NETWORK_SEP))))
        (jm_append_1 l_stringBuffer (jm_getPath_0 this))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_nameP))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_toFileSystemString_0) (cl-defgeneric jm_toFileSystemString_0 (this)))
(cl-defmethod jm_toFileSystemString_0 ((this AbPath))
  (let (l_filePathData l_stringBuffer)
    (cl-block jreturn
        (if (jm_hasSchema_0 this)
            (progn
            (setf l_filePathData (FilePathData.jm_getInstance_0))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_schema))
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_COLON))
            (jm_append_1 l_stringBuffer (slot-value l_filePathData 'f_PATH_START))
            (jm_append_1 l_stringBuffer (FilePathUtil.jm_adjust_1 (jm_getPath_0 this)))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_nameP))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))
            (progn
            (cl-return-from jreturn (JR.concat (FilePathUtil.jm_adjust_1 (jm_getPath_0 this)) (JR.lexicalField this 'f_nameP))))))))

    
(unless (fboundp 'jm_getPath_0) (cl-defgeneric jm_getPath_0 (this)))
(cl-defmethod jm_getPath_0 ((this AbPath))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_path)))))

    
(unless (fboundp 'jm_setPath_1) (cl-defgeneric jm_setPath_1 (this p1)))
(cl-defmethod jm_setPath_1 ((this AbPath) l_path)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_path) l_path))))


(JR.classPackage "AbPath" "org.allbinary.logic.io.path")

