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

(defvar PreLogUtil.jcell_LABEL :jnone)
(defun PreLogUtil.jstatic_LABEL ()
  (when (eq PreLogUtil.jcell_LABEL :jnone) (setq PreLogUtil.jcell_LABEL nil) (setq PreLogUtil.jcell_LABEL "org.allbinary"))
  PreLogUtil.jcell_LABEL)
(defun PreLogUtil.jset_LABEL (value) (setq PreLogUtil.jcell_LABEL value))
(gv-define-simple-setter PreLogUtil.jstatic_LABEL PreLogUtil.jset_LABEL)

    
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
  (let (l_className l_actualClassName l_message)
    (cl-block jreturn
        (setf l_className (PreLogUtil.jstatic_LABEL))
        (setf l_actualClassName (JR.className l_anyType))
        (if (not (null l_actualClassName))
            (progn
            (setf l_className l_actualClassName)))
        (setf l_message (jm_get_4 (LogFormatUtil.jm_getInstance_0) l_className l_functionName l_specialMessage l_exception))
        (jm_i_2 (slot-value (android.jstatic_util) 'f_Log) (PreLogUtil.jstatic_LABEL) l_message))))

    
(defun PreLogUtil.jm_putS_3 (l_specialMessage l_className l_functionName)
  (let ()
    (cl-block jreturn
        (PreLogUtil.jm_putSE_4 l_specialMessage l_className l_functionName (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))))

    
(defun PreLogUtil.jm_putSE_4 (l_specialMessage l_className l_functionName l_exception)
  (let (l_message)
    (cl-block jreturn
        (setf l_message (jm_get_4 (LogFormatUtil.jm_getInstance_0) l_className l_functionName l_specialMessage l_exception))
        (jm_i_2 (slot-value (android.jstatic_util) 'f_Log) l_className l_message))))


(JR.classPackage "PreLogUtil" "org.allbinary.logic.communication.log")

