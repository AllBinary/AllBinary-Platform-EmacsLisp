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
;;;; package org.allbinary.thread

;This is mainly for network communications.
(defclass SecondaryThreadPool (ThreadPool)
  ())

(defvar SecondaryThreadPool.jcell_instance :jnone)
(defun SecondaryThreadPool.jstatic_instance ()
  (when (eq SecondaryThreadPool.jcell_instance :jnone) (setq SecondaryThreadPool.jcell_instance nil) (setq SecondaryThreadPool.jcell_instance (SecondaryThreadPool.jnew_3 "Secondary" 1 (ThreadPool.jstatic_NORMAL_PRIORITY))))
  SecondaryThreadPool.jcell_instance)
(defun SecondaryThreadPool.jset_instance (value) (setq SecondaryThreadPool.jcell_instance value))
(gv-define-simple-setter SecondaryThreadPool.jstatic_instance SecondaryThreadPool.jset_instance)

    
(defun SecondaryThreadPool.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SecondaryThreadPool.jstatic_instance)))))

    
(defun SecondaryThreadPool.jnew_3 (l_poolName l_numThreads l_priority)
  (let ((this (make-instance 'SecondaryThreadPool)))
    (SecondaryThreadPool.jinit_3 this l_poolName l_numThreads l_priority)
    this))

(defun SecondaryThreadPool.jinit_3 (this l_poolName l_numThreads l_priority)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ThreadPool" 3 this l_poolName l_numThreads l_priority) nil)))
  this)

    
(unless (fboundp 'jm_runTask_1) (cl-defgeneric jm_runTask_1 (this p1)))
(cl-defmethod jm_runTask_1 ((this SecondaryThreadPool) l_task)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendlong_1 (jm_append_1 (StringMaker.jnew_0) (jm_toString_1 (StringUtil.jm_getInstance_0) l_task)) (JR.currentTimeMillis))) this (slot-value (JR.lexicalField this 'f_threadPoolStrings) 'f_ADD_TASK))
        (JR.superCall (quote ThreadPool) (function jm_runTask_1) this l_task))))

    
(unless (fboundp 'jm_startTask_1) (cl-defgeneric jm_startTask_1 (this p1)))
(cl-defmethod jm_startTask_1 ((this SecondaryThreadPool) l_task)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendlong_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_threadPoolStrings) 'f_START_TASK)) (jm_toString_1 (StringUtil.jm_getInstance_0) l_task)) (JR.currentTimeMillis))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN)))))

    
(unless (fboundp 'jm_completedTask_1) (cl-defgeneric jm_completedTask_1 (this p1)))
(cl-defmethod jm_completedTask_1 ((this SecondaryThreadPool) l_task)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendlong_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_threadPoolStrings) 'f_COMPLETE_TASK)) (jm_toString_1 (StringUtil.jm_getInstance_0) l_task)) (JR.currentTimeMillis))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN)))))
(JR.inheritStatics "SecondaryThreadPool" "ThreadPool")


(JR.classPackage "SecondaryThreadPool" "org.allbinary.thread")

