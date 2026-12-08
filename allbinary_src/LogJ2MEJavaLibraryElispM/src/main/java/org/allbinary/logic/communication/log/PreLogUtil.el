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
  (let ()
    (cl-block jreturn
        (PreLogUtil.jm_putOE_4 l_specialMessage l_anyType l_functionName (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))))

    
(defun PreLogUtil.jm_putOE_4 (l_specialMessage l_anyType l_functionName l_exception)
  (let (l_className l_message)
    (cl-block jreturn
        (setf l_className (slot-value (CommonStrings.jm_getInstance_0) 'f_EMPTY))
        (if (not (null (JR.className l_anyType)))
            (progn
            (setf l_className (JR.newString (JR.className l_anyType)))))
        (setf l_message (jm_get_4 (LogFormatUtil.jm_getInstance_0) l_className l_functionName l_specialMessage l_exception))
        (JR.print (PreLogUtil.jstatic_LOG_SUCCESS))
        (JR.println l_message))))

    
(defun PreLogUtil.jm_putS_3 (l_specialMessage l_className l_functionName)
  (let ()
    (cl-block jreturn
        (PreLogUtil.jm_putSE_4 l_specialMessage l_className l_functionName (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))))

    
(defun PreLogUtil.jm_putSE_4 (l_specialMessage l_className l_functionName l_exception)
  (let (l_message)
    (cl-block jreturn
        (setf l_message (jm_get_4 (LogFormatUtil.jm_getInstance_0) l_className l_functionName l_specialMessage l_exception))
        (JR.print (PreLogUtil.jstatic_LOG_SUCCESS))
        (JR.println l_message))))

    
(defun PreLogUtil.jm_getClassName_1 (l_anyType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.className l_anyType)))))


(JR.classPackage "PreLogUtil" "org.allbinary.logic.communication.log")

