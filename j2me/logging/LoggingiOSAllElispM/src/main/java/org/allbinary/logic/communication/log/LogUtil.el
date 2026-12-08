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
  ((f_logFormatUtil :initform nil)))

(defvar LogUtil.jcell_instance :jnone)
(defun LogUtil.jstatic_instance ()
  (when (eq LogUtil.jcell_instance :jnone) (setq LogUtil.jcell_instance nil) (setq LogUtil.jcell_instance (LogUtil.jnew_0)))
  LogUtil.jcell_instance)
(defun LogUtil.jset_instance (value) (setq LogUtil.jcell_instance value))
(gv-define-simple-setter LogUtil.jstatic_instance LogUtil.jset_instance)

(defvar LogUtil.jcell_LOG_SUCCESS :jnone)
(defun LogUtil.jstatic_LOG_SUCCESS ()
  (when (eq LogUtil.jcell_LOG_SUCCESS :jnone) (setq LogUtil.jcell_LOG_SUCCESS nil) (setq LogUtil.jcell_LOG_SUCCESS "org.allbinary: "))
  LogUtil.jcell_LOG_SUCCESS)
(defun LogUtil.jset_LOG_SUCCESS (value) (setq LogUtil.jcell_LOG_SUCCESS value))
(gv-define-simple-setter LogUtil.jstatic_LOG_SUCCESS LogUtil.jset_LOG_SUCCESS)

    
(defun LogUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LogUtil.jstatic_instance)))))

    
(defun LogUtil.jnew_0 ()
  (let ((this (make-instance 'LogUtil)))
    (LogUtil.jinit_0 this)
    this))

(defun LogUtil.jinit_0 (this)
    (setf (slot-value this 'f_logFormatUtil) (LogFormatUtil.jm_getInstance_0))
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
  (let (l_className l_message)
    (cl-block jreturn
        (setf l_className (slot-value (CommonStrings.jm_getInstance_0) 'f_EMPTY))
        (if (not (null (JR.className l_anyType)))
            (progn
            (setf l_className (JR.newString (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.className l_anyType)) (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON)) (Integer.jm_toHexString_1 (jm_hashCode_1 (TsUtil.jm_getInstance_0) l_anyType))))))))
        (setf l_message (jm_getS_3 (JR.lexicalField this 'f_logFormatUtil) l_className l_functionName l_specialMessage))
        (JR.print (LogUtil.jstatic_LOG_SUCCESS))
        (JR.println l_message))))

    
(unless (fboundp 'jm_putFS_3) (cl-defgeneric jm_putFS_3 (this p1 p2 p3)))
(cl-defmethod jm_putFS_3 ((this LogUtil) l_specialMessage l_className l_functionName)
  (let (l_message)
    (cl-block jreturn
        (setf l_className (JR.newString (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) l_className) (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON)) (Integer.jm_toHexString_1 (jm_hashCode_1 (TsUtil.jm_getInstance_0) (JR.lexicalField this 'f_anyType)))))))
        (setf l_message (jm_getS_3 (JR.lexicalField this 'f_logFormatUtil) l_className l_functionName l_specialMessage))
        (JR.print (LogUtil.jstatic_LOG_SUCCESS))
        (JR.println l_message))))

    
(unless (fboundp 'jm_put_4) (cl-defgeneric jm_put_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_put_4 ((this LogUtil) l_specialMessage l_anyType l_functionName l_exception)
  (let (l_className l_message)
    (cl-block jreturn
        (setf l_className (slot-value (CommonStrings.jm_getInstance_0) 'f_EMPTY))
        (if (not (null (JR.className l_anyType)))
            (progn
            (setf l_className (JR.newString (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.className l_anyType)) (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON)) (Integer.jm_toHexString_1 (jm_hashCode_1 (TsUtil.jm_getInstance_0) l_anyType))))))))
        (setf l_message (jm_get_4 (JR.lexicalField this 'f_logFormatUtil) l_className l_functionName l_specialMessage l_exception))
        (JR.print (LogUtil.jstatic_LOG_SUCCESS))
        (JR.println l_message))))


(JR.classPackage "LogUtil" "org.allbinary.logic.communication.log")

