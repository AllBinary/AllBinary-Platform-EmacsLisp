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
(defclass PreLogUtil (JObject)
  ())

(defvar PreLogUtil.jcell_LOG_SUCCESS :jnone)
(defun PreLogUtil.jstatic_LOG_SUCCESS ()
  (when (eq PreLogUtil.jcell_LOG_SUCCESS :jnone) (setq PreLogUtil.jcell_LOG_SUCCESS nil) (setq PreLogUtil.jcell_LOG_SUCCESS "org.allbinary: "))
  PreLogUtil.jcell_LOG_SUCCESS)
(defun PreLogUtil.jset_LOG_SUCCESS (value) (setq PreLogUtil.jcell_LOG_SUCCESS value))
(gv-define-simple-setter PreLogUtil.jstatic_LOG_SUCCESS PreLogUtil.jset_LOG_SUCCESS)

    
(defun PreLogUtil.jnew_0 ()
  (let ((this (make-instance 'PreLogUtil)))
    (PreLogUtil.jinit_0 this)
    this))

(defun PreLogUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun PreLogUtil.jm_put_3 (l_specialMessage l_anyType l_functionName)
  (let (l_className l_message)
    (cl-block jreturn
        (setf l_className (PreLogUtil.jm_getClassName_1 l_anyType))
        (if (null l_className)
            (progn
            (setf l_className (slot-value (CommonStrings.jm_getInstance_0) 'f_EMPTY))))
        (setf l_className (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) l_className) (slot-value (CommonSeps.jm_getInstance_0) 'f_FORWARD_SLASH)) (jm_toString_1 (StringUtil.jm_getInstance_0) l_anyType))))
        (setf l_message (jm_getS_3 (LogFormatUtil.jm_getInstance_0) l_className l_functionName l_specialMessage))
        (jm_debug_1 (jm_log_0 (PlayN.jm_getInstance_0)) (JR.concat (PreLogUtil.jstatic_LOG_SUCCESS) l_message)))))

    
(defun PreLogUtil.jm_putOE_4 (l_specialMessage l_anyType l_functionName l_exception)
  (let (l_className l_message)
    (cl-block jreturn
        (setf l_className (PreLogUtil.jm_getClassName_1 l_anyType))
        (if (null l_className)
            (progn
            (setf l_className (slot-value (CommonStrings.jm_getInstance_0) 'f_EMPTY))))
        (setf l_className (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) l_className) (slot-value (CommonSeps.jm_getInstance_0) 'f_FORWARD_SLASH)) (jm_toString_1 (StringUtil.jm_getInstance_0) l_anyType))))
        (setf l_message (jm_get_4 (LogFormatUtil.jm_getInstance_0) l_className l_functionName l_specialMessage l_exception))
        (jm_error_2 (jm_log_0 (PlayN.jm_getInstance_0)) (JR.concat (PreLogUtil.jstatic_LOG_SUCCESS) l_message) l_exception))))

    
(defun PreLogUtil.jm_putS_3 (l_specialMessage l_className l_functionName)
  (let (l_message)
    (cl-block jreturn
        (setf l_message (jm_getS_3 (LogFormatUtil.jm_getInstance_0) l_className l_functionName l_specialMessage))
        (jm_debug_1 (jm_log_0 (PlayN.jm_getInstance_0)) (JR.concat (PreLogUtil.jstatic_LOG_SUCCESS) l_message)))))

    
(defun PreLogUtil.jm_putSE_4 (l_specialMessage l_className l_functionName l_exception)
  (let (l_message)
    (cl-block jreturn
        (setf l_message (jm_get_4 (LogFormatUtil.jm_getInstance_0) l_className l_functionName l_specialMessage l_exception))
        (jm_error_2 (jm_log_0 (PlayN.jm_getInstance_0)) (JR.concat (PreLogUtil.jstatic_LOG_SUCCESS) l_message) l_exception))))

    
(defun PreLogUtil.jm_getClassName_1 (l_anyType)
  (JR.throw (JR.newException "UnsupportedOperationException" "native method PreLogUtil.getClassName has a parameter or result type the Lisp JNI runtime does not pass")))


(JR.classPackage "PreLogUtil" "org.allbinary.logic.communication.log")

