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
(defclass LogUtil (JObject)
  ((f_commonSeps :initform nil)
   (f_logFormatUtil :initform nil)
   (f_LABEL :initform nil)))

(defvar LogUtil.jcell_instance :jnone)
(defun LogUtil.jstatic_instance ()
  (when (eq LogUtil.jcell_instance :jnone) (setq LogUtil.jcell_instance nil) (setq LogUtil.jcell_instance (LogUtil.jnew_0)))
  LogUtil.jcell_instance)
(defun LogUtil.jset_instance (value) (setq LogUtil.jcell_instance value))
(gv-define-simple-setter LogUtil.jstatic_instance LogUtil.jset_instance)

    
(defun LogUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LogUtil.jstatic_instance)))))

    
(defun LogUtil.jnew_0 ()
  (let ((this (make-instance 'LogUtil)))
    (LogUtil.jinit_0 this)
    this))

(defun LogUtil.jinit_0 (this)
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_logFormatUtil) (LogFormatUtil.jm_getInstance_0))
    (setf (slot-value this 'f_LABEL) "org.allbinary")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_putL_1) (cl-defgeneric jm_putL_1 (this p1)))
(cl-defmethod jm_putL_1 ((this LogUtil) l_log)
  (let (l_specialMessage l_anyType l_functionName l_exception)
    (cl-block jreturn
        (setf l_specialMessage (jm_getSpecialMessage_0 l_log))
        (setf l_anyType (jm_getObject_0 l_log))
        (setf l_functionName (jm_getFunctionName_0 l_log))
        (setf l_exception (jm_getThrowable_0 l_log))
        (jm_put_4 this l_specialMessage l_anyType l_functionName l_exception))))

    
(unless (fboundp 'jm_putF_3) (cl-defgeneric jm_putF_3 (this p1 p2 p3)))
(cl-defmethod jm_putF_3 ((this LogUtil) l_specialMessage l_anyType l_functionName)
  (let ()
    (cl-block jreturn
        (jm_put_4 this l_specialMessage l_anyType l_functionName (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))))

    
(unless (fboundp 'jm_putFS_3) (cl-defgeneric jm_putFS_3 (this p1 p2 p3)))
(cl-defmethod jm_putFS_3 ((this LogUtil) l_specialMessage l_string l_functionName)
  (let ()
    (cl-block jreturn
        (jm_putS_4 this l_specialMessage l_string l_functionName (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))))

    
(unless (fboundp 'jm_put_4) (cl-defgeneric jm_put_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_put_4 ((this LogUtil) l_specialMessage l_anyType l_functionName l_exception)
  (let (l_className l_message)
    (cl-block jreturn
        (setf l_className (JR.lexicalField this 'f_LABEL))
        (setf l_className (JR.newString (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.className l_anyType)) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_COLON)) (Integer.jm_toHexString_1 (jm_hashCode_1 (TsUtil.jm_getInstance_0) l_anyType))))))
        (setf l_message (jm_get_4 (JR.lexicalField this 'f_logFormatUtil) l_className l_functionName l_specialMessage l_exception))
        (jm_i_2 (slot-value (android.jstatic_util) 'f_Log) (JR.lexicalField this 'f_LABEL) l_message))))

    
(unless (fboundp 'jm_putS_4) (cl-defgeneric jm_putS_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_putS_4 ((this LogUtil) l_specialMessage l_string l_functionName l_exception)
  (let (l_className l_message)
    (cl-block jreturn
        (setf l_className (JR.lexicalField this 'f_LABEL))
        (setf l_className (JR.newString (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) l_string) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_COLON)) (Integer.jm_toHexString_1 (jm_hashCode_1 (TsUtil.jm_getInstance_0) l_string))))))
        (setf l_message (jm_get_4 (JR.lexicalField this 'f_logFormatUtil) l_className l_functionName l_specialMessage l_exception))
        (jm_i_2 (slot-value (android.jstatic_util) 'f_Log) (JR.lexicalField this 'f_LABEL) l_message))))


(JR.classPackage "LogUtil" "org.allbinary.logic.communication.log")

