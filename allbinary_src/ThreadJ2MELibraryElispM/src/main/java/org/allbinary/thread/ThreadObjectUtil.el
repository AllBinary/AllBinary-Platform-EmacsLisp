;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.thread

(defclass ThreadObjectUtil (JObject)
  ((f_NULL_PRIORITY_RUNNABLE :initform nil)))

(defvar ThreadObjectUtil.jcell_instance :jnone)
(defun ThreadObjectUtil.jstatic_instance ()
  (when (eq ThreadObjectUtil.jcell_instance :jnone) (setq ThreadObjectUtil.jcell_instance nil) (setq ThreadObjectUtil.jcell_instance (ThreadObjectUtil.jnew_0)))
  ThreadObjectUtil.jcell_instance)
(defun ThreadObjectUtil.jset_instance (value) (setq ThreadObjectUtil.jcell_instance value))
(gv-define-simple-setter ThreadObjectUtil.jstatic_instance ThreadObjectUtil.jset_instance)

(defun ThreadObjectUtil.jnew_0 ()
  (let ((this (make-instance 'ThreadObjectUtil)))
    (ThreadObjectUtil.jinit_0 this)
    this))

(defun ThreadObjectUtil.jinit_0 (this)
    (setf (slot-value this 'f_NULL_PRIORITY_RUNNABLE) (NullPriorityRunnable.jnew_0))
  this)

    
(defun ThreadObjectUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ThreadObjectUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_notifyObject_1) (cl-defgeneric jm_notifyObject_1 (this p1)))
(cl-defmethod jm_notifyObject_1 ((this ThreadObjectUtil) l_anyType)
  (let ()
    (cl-block jreturn
        (jm_notify_0 l_anyType))))

    
(unless (fboundp 'jm_waitObject_1) (cl-defgeneric jm_waitObject_1 (this p1)))
(cl-defmethod jm_waitObject_1 ((this ThreadObjectUtil) l_anyType)
  (let ()
    (cl-block jreturn
        (jm_wait_0 l_anyType))))

    
(unless (fboundp 'jm_waitObjectFor_2) (cl-defgeneric jm_waitObjectFor_2 (this p1 p2)))
(cl-defmethod jm_waitObjectFor_2 ((this ThreadObjectUtil) l_anyType l_delay)
  (let ()
    (cl-block jreturn
        (jm_waitFor_2 (TsUtil.jm_getInstance_0) l_anyType l_delay))))

    
(unless (fboundp 'jm_processThread_1) (cl-defgeneric jm_processThread_1 (this p1)))
(cl-defmethod jm_processThread_1 ((this ThreadObjectUtil) l_runnable)
  (let (l_thread)
    (cl-block jreturn
        (setf l_thread (Thread.jnew_1 l_runnable))
        (jm_start_0 l_thread))))


(JR.classPackage "ThreadObjectUtil" "org.allbinary.thread")

