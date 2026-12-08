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
;;;; package org.allbinary.logic.communication.log

;ActualPlatform
(defclass LogFormatUtil (JObject)
  ((f_timeStampUtil :initform nil)
   (f_commonSeps :initform nil)
   (f_NONE :initform nil)
   (f_LOG_ERROR :initform nil)
   (f_EMPTY :initform nil)
   (f_STACK_TRACE :initform nil)
   (f_TIME :initform nil)
   (f_CLASS_NAME :initform nil)
   (f_FUNCTION_CALL :initform nil)
   (f_SPECIAL_MESSAGE :initform nil)
   (f_stringUtil :initform nil)
   (f_exceptionUtil :initform nil)
   (f_nullUtil :initform nil)))

(defvar LogFormatUtil.jcell_instance :jnone)
(defun LogFormatUtil.jstatic_instance ()
  (when (eq LogFormatUtil.jcell_instance :jnone) (setq LogFormatUtil.jcell_instance nil) (setq LogFormatUtil.jcell_instance (LogFormatUtil.jnew_0)))
  LogFormatUtil.jcell_instance)
(defun LogFormatUtil.jset_instance (value) (setq LogFormatUtil.jcell_instance value))
(gv-define-simple-setter LogFormatUtil.jstatic_instance LogFormatUtil.jset_instance)

    
(defun LogFormatUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LogFormatUtil.jstatic_instance)))))

    
(defun LogFormatUtil.jnew_0 ()
  (let ((this (make-instance 'LogFormatUtil)))
    (LogFormatUtil.jinit_0 this)
    this))

(defun LogFormatUtil.jinit_0 (this)
    (setf (slot-value this 'f_timeStampUtil) (TimeStampUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_NONE) "None")
    (setf (slot-value this 'f_LOG_ERROR) (JR.unescape "\\nLog-Error: "))
    (setf (slot-value this 'f_EMPTY) "Empty")
    (setf (slot-value this 'f_STACK_TRACE) (JR.unescape "\\nStack Trace: "))
    (setf (slot-value this 'f_TIME) "Time: ")
    (setf (slot-value this 'f_CLASS_NAME) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
    (setf (slot-value this 'f_FUNCTION_CALL) (slot-value (CommonLabels.jm_getInstance_0) 'f_COLON_SEP))
    (setf (slot-value this 'f_SPECIAL_MESSAGE) "> ")
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_exceptionUtil) (ExceptionUtil.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_get_4) (cl-defgeneric jm_get_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_get_4 ((this LogFormatUtil) l_className l_functionName l_specialMessage l_exception)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (jm_getF_2 this l_className l_functionName))
        (jm_append_1 l_stringBuffer (jm_getO_1 this l_exception))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_SPECIAL_MESSAGE))
        (jm_append_1 l_stringBuffer l_specialMessage)
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_NEW_LINE))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getS_3) (cl-defgeneric jm_getS_3 (this p1 p2 p3)))
(cl-defmethod jm_getS_3 ((this LogFormatUtil) l_className l_functionName l_specialMessage)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (jm_getF_2 this l_className l_functionName))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_SPECIAL_MESSAGE))
        (jm_append_1 l_stringBuffer l_specialMessage)
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_NEW_LINE))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getF_2) (cl-defgeneric jm_getF_2 (this p1 p2)))
(cl-defmethod jm_getF_2 ((this LogFormatUtil) l_className l_functionName)
  (let (l_stringBuffer)
    (cl-block jreturn
        (if (null l_functionName)
            (progn
            (setf l_functionName (JR.lexicalField this 'f_NONE))))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_TIME))
        (jm_append_1 l_stringBuffer (jm_getAsString_0 (JR.lexicalField this 'f_timeStampUtil)))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_CLASS_NAME))
        (jm_append_1 l_stringBuffer l_className)
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_FUNCTION_CALL))
        (jm_append_1 l_stringBuffer l_functionName)
        (cl-return-from jreturn l_stringBuffer))))

    
(unless (fboundp 'jm_getO_1) (cl-defgeneric jm_getO_1 (this p1)))
(cl-defmethod jm_getO_1 ((this LogFormatUtil) l_exception)
  (let (l_stringBuffer l_exceptionAsString)
    (cl-block jreturn
        (if (not (eq l_exception (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT)))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_LOG_ERROR))
            (setf l_exceptionAsString (JR.toString l_exception))
            (if (not (null l_exceptionAsString))
                (progn
                (jm_append_1 l_stringBuffer l_exceptionAsString))
                (progn
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_EMPTY))))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_STACK_TRACE))
            (if (not (eq l_exception (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT)))
                (progn
                (jm_append_1 l_stringBuffer (jm_getStackTrace_1 (JR.lexicalField this 'f_exceptionUtil) l_exception)))
                (progn
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_stringUtil) 'f_NULL_STRING))))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))
            (progn
            (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))))


(JR.classPackage "LogFormatUtil" "org.allbinary.logic.communication.log")

