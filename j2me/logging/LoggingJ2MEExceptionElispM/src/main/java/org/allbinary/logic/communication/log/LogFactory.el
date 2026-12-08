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
(defclass LogFactory (JObject)
  ())

(defvar LogFactory.jcell_LOG :jnone)
(defun LogFactory.jstatic_LOG ()
  (when (eq LogFactory.jcell_LOG :jnone) (setq LogFactory.jcell_LOG nil) (setq LogFactory.jcell_LOG (Log.jnew_4 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))))
  LogFactory.jcell_LOG)
(defun LogFactory.jset_LOG (value) (setq LogFactory.jcell_LOG value))
(gv-define-simple-setter LogFactory.jstatic_LOG LogFactory.jset_LOG)

(defun LogFactory.jnew_0 ()
  (let ((this (make-instance 'LogFactory)))
    (LogFactory.jinit_0 this)
    this))

(defun LogFactory.jinit_0 (this)
  this)

    
(defun LogFactory.jm_getInstanceD_0 ()
  (let (l_stringUtil l_nullUtil)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_nullUtil (NullUtil.jm_getInstance_0))
        (cl-return-from jreturn (Log.jnew_4 (slot-value l_stringUtil 'f_EMPTY_STRING) (slot-value l_nullUtil 'f_NULL_OBJECT) (slot-value l_stringUtil 'f_EMPTY_STRING) (slot-value l_nullUtil 'f_NULL_OBJECT))))))

    
(defun LogFactory.jm_getInstance_4 (l_specialMessage l_anyType l_functionName l_exception)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Log.jnew_4 l_specialMessage l_anyType l_functionName l_exception)))))

    
(defun LogFactory.jm_getInstanceF_3 (l_specialMessage l_anyType l_functionName)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LogFactory.jstatic_LOG)))))


(JR.classPackage "LogFactory" "org.allbinary.logic.communication.log")

