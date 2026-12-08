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
  ((f_MESSAGE :initform nil)
   (f_isFirstException :initform nil)
   (f_timeDelayHelper :initform nil)
   (f_abeClientInformation :initform nil)
   (f_stringBuffer :initform nil)))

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
    (setf (slot-value this 'f_MESSAGE) "message")
    (setf (slot-value this 'f_isFirstException) t)
    (setf (slot-value this 'f_timeDelayHelper) (TimeDelayHelper.jnew_1 200000))
    
    (setf (slot-value this 'f_stringBuffer) (StringMaker.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_putL_1) (cl-defgeneric jm_putL_1 (this p1)))
(cl-defmethod jm_putL_1 ((this LogUtil) l_log)
  (let (l_specialMessage l_anyType l_functionName l_exception)
    (cl-block jreturn
        (if (null l_log)
            (progn
            (cl-return-from jreturn)))
        (setf l_specialMessage (jm_getSpecialMessage_0 l_log))
        (setf l_anyType (jm_getObject_0 l_log))
        (setf l_functionName (jm_getFunctionName_0 l_log))
        (setf l_exception (jm_getThrowable_0 l_log))
        (jm_put_4 this l_specialMessage l_anyType l_functionName l_exception))))

    
(unless (fboundp 'jm_putF_3) (cl-defgeneric jm_putF_3 (this p1 p2 p3)))
(cl-defmethod jm_putF_3 ((this LogUtil) l_specialMessage l_anyType l_functionName)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_putFS_3) (cl-defgeneric jm_putFS_3 (this p1 p2 p3)))
(cl-defmethod jm_putFS_3 ((this LogUtil) l_specialMessage l_className l_functionName)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_put_4) (cl-defgeneric jm_put_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_put_4 ((this LogUtil) l_specialMessage l_anyType l_functionName l_exception)
  (let (l_className l_message l_hashtable)
    (cl-block jreturn
        (if (not (null l_exception))
            (progn
            (if (= (jm_compareTo_1 (JR.className l_exception) (jm_getName_0 "XmlRpcException")) 0)
                (progn
                (cl-return-from jreturn)))
            (if (= (jm_compareTo_1 (JR.className l_exception) (jm_getName_0 "IOException")) 0)
                (progn
                (cl-return-from jreturn)))
            (if (or (JR.lexicalField this 'f_isFirstException) (jm_isTimeTNT_0 (JR.lexicalField this 'f_timeDelayHelper)))
                (progn
                (setf l_className (slot-value (CommonStrings.jm_getInstance_0) 'f_EMPTY))
                (setf (JR.lexicalField this 'f_isFirstException) nil)
                (if (and (not (null l_anyType)) (not (null (JR.className l_anyType))))
                    (progn
                    (setf l_className (JR.newString (JR.className l_anyType)))))
                (setf l_message (jm_get_4 (LogFormatUtil.jm_getInstance_0) l_className l_functionName l_specialMessage l_exception))
                (condition-case jcaught (progn
                    (JR.println "Eeeek")
                    (if (null (JR.lexicalField this 'f_abeClientInformation))
                        (progn
                        (JR.throw (JR.newException "RuntimeException"))))
                    (setf l_hashtable (jm_toHashtable_0 (JR.lexicalField this 'f_abeClientInformation)))
                    (jm_delete_2 (JR.lexicalField this 'f_stringBuffer) 0 (jm_length_0 (JR.lexicalField this 'f_stringBuffer)))
                    (jm_append_1 (JR.lexicalField this 'f_stringBuffer) l_message)
                    (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
                    (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (jm_get_0 (SpecialMessageUtil.jm_getInstance_0)))
                    (jm_put_2 l_hashtable (JR.lexicalField this 'f_MESSAGE) (jm_toString_0 (JR.lexicalField this 'f_stringBuffer)))
                    (jm_get_1 (XmlRpcRemoteLogClient.jnew_1 (JR.lexicalField this 'f_abeClientInformation)) l_hashtable)) (error (cond
 ((JR.catchMatches jcaught (quote (Throwable ))) (let ((l_e (JR.caught jcaught)))
                    (JR.println "Exception")
                    (jm_printStackTrace_0 l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))))))


(JR.classPackage "LogUtil" "org.allbinary.logic.communication.log")

