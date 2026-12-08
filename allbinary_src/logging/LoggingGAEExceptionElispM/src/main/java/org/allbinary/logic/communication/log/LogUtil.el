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
  ((f_logger :initform nil)
   (f_logFormatUtil :initform nil)))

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
    (setf (slot-value this 'f_logger) (Logger.jm_getLogger_1 (jm_getName_0 "LogUtil")))
    (setf (slot-value this 'f_logFormatUtil) (LogFormatUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this LogUtil))
  (let ()
    (cl-block jreturn
        (PreLogUtil.jm_put_3 "Loggin Initialized" this "init()"))))

    
(unless (fboundp 'jm_putL_1) (cl-defgeneric jm_putL_1 (this p1)))
(cl-defmethod jm_putL_1 ((this LogUtil) l_log)
  (let (l_exception l_specialMessage l_anyType l_functionName l_className l_clazz l_message)
    (cl-block jreturn
        (setf l_exception (jm_getThrowable_0 l_log))
        (condition-case jcaught (progn
            (if (not (null l_exception))
                (progn
                (setf l_specialMessage (jm_getSpecialMessage_0 l_log))
                (setf l_anyType (jm_getObject_0 l_log))
                (setf l_functionName (jm_getFunctionName_0 l_log))
                (setf l_className (slot-value (CommonStrings.jm_getInstance_0) 'f_EMPTY))
                (setf l_clazz (JR.className l_anyType))
                (if (not (null (jm_getName_0 l_clazz)))
                    (progn
                    (setf l_className (jm_getName_0 l_clazz))))
                (setf l_message (jm_get_4 (JR.lexicalField this 'f_logFormatUtil) l_className l_functionName l_specialMessage l_exception))
                (jm_log_2 (JR.lexicalField this 'f_logger) (Level.jstatic_INFO) l_message)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            nil)) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_put_4) (cl-defgeneric jm_put_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_put_4 ((this LogUtil) l_specialMessage l_anyType l_functionName l_exception)
  (let (l_className l_clazz l_message)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_className (slot-value (CommonStrings.jm_getInstance_0) 'f_EMPTY))
            (setf l_clazz (JR.className l_anyType))
            (if (not (null (jm_getName_0 l_clazz)))
                (progn
                (setf l_className (jm_getName_0 l_clazz))))
            (setf l_message (jm_getS_3 (JR.lexicalField this 'f_logFormatUtil) l_className l_functionName l_specialMessage))
            (if (not (null l_exception))
                (progn
                (jm_log_3 (JR.lexicalField this 'f_logger) (Level.jstatic_SEVERE) l_message l_exception))
                (progn
                (jm_log_2 (JR.lexicalField this 'f_logger) (Level.jstatic_INFO) l_message)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            nil)) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "LogUtil" "org.allbinary.logic.communication.log")

