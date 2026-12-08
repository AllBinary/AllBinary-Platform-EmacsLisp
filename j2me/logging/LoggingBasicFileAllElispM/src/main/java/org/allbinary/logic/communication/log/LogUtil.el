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
  ())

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
        (FileLog.jm_put_3 l_specialMessage l_anyType l_functionName))))

    
(unless (fboundp 'jm_putFS_3) (cl-defgeneric jm_putFS_3 (this p1 p2 p3)))
(cl-defmethod jm_putFS_3 ((this LogUtil) l_specialMessage l_className l_functionName)
  (let ()
    (cl-block jreturn
        (FileLog.jm_put_3 l_specialMessage l_className l_functionName))))

    
(unless (fboundp 'jm_put_4) (cl-defgeneric jm_put_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_put_4 ((this LogUtil) l_specialMessage l_anyType l_functionName l_exception)
  (let ()
    (cl-block jreturn
        (FileLog.jm_put_4 l_specialMessage l_anyType l_functionName l_exception))))


(JR.classPackage "LogUtil" "org.allbinary.logic.communication.log")

