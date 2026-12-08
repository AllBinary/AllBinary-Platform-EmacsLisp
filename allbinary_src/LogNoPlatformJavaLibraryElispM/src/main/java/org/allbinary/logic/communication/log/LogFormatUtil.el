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

;NoPlatform
(defclass LogFormatUtil (JObject)
  ())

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
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_get_4) (cl-defgeneric jm_get_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_get_4 ((this LogFormatUtil) l_className l_functionName l_specialMessage l_exception)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getS_3) (cl-defgeneric jm_getS_3 (this p1 p2 p3)))
(cl-defmethod jm_getS_3 ((this LogFormatUtil) l_className l_functionName l_specialMessage)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getO_1) (cl-defgeneric jm_getO_1 (this p1)))
(cl-defmethod jm_getO_1 ((this LogFormatUtil) l_exception)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "LogFormatUtil" "org.allbinary.logic.communication.log")

