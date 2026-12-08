;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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

(defclass PooledThread (Thread)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_threadObjectUtil :initform nil)
   (f_threadPool :initform nil)
   (f_INTERRUPT_EXCEPTION :initform nil)))

    
(defun PooledThread.jnew_1 (l_threadPool)
  (let ((this (make-instance 'PooledThread)))
    (PooledThread.jinit_1 this l_threadPool)
    this))

(defun PooledThread.jinit_1 (this l_threadPool)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Thread" 1 this (jm_createName_0 l_threadPool))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_threadObjectUtil) (ThreadObjectUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_INTERRUPT_EXCEPTION) "Exit InterruptedException") nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf (JR.lexicalField this 'f_threadPool) l_threadPool)))
  this)

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this PooledThread))
  (let (l_task2 l_logUtil)
    (cl-block jreturn
        (jm_threadStarted_0 (JR.lexicalField this 'f_threadPool))
        (cl-block jbreak (while t
                (cl-block jcontinue
            (setf l_task2 (slot-value (JR.lexicalField this 'f_threadObjectUtil) 'f_NULL_PRIORITY_RUNNABLE))
            (condition-case jcaught (progn
                (setf l_task2 (jm_getTask_0 (JR.lexicalField this 'f_threadPool)))
                (setf (slot-value (JR.lexicalField this 'f_threadPool) 'f_runningTask) t)
                (jm_startTask_1 (JR.lexicalField this 'f_threadPool) l_task2)) (error (cond
 ((JR.catchMatches jcaught (quote (InterruptedException ))) (let ((l_ex (JR.caught jcaught)))
                (setf l_logUtil (LogUtil.jm_getInstance_0))
                (jm_putF_3 l_logUtil (JR.lexicalField this 'f_INTERRUPT_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
                (cl-return-from jbreak))) (t (signal (car jcaught) (cdr jcaught))))))
            (if (eq l_task2 (slot-value (JR.lexicalField this 'f_threadObjectUtil) 'f_NULL_PRIORITY_RUNNABLE))
                (progn
                (cl-return-from jbreak)))
            (condition-case jcaught (progn
                (jm_run_0 l_task2)
                (jm_completedTask_1 (JR.lexicalField this 'f_threadPool) l_task2)
                (setf (slot-value (JR.lexicalField this 'f_threadPool) 'f_runningTask) nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (setf l_logUtil (LogUtil.jm_getInstance_0))
                (jm_put_4 l_logUtil (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL)) (jm_toString_1 (StringUtil.jm_getInstance_0) l_task2))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
        (jm_threadStopped_0 (JR.lexicalField this 'f_threadPool)))))
(JR.inheritStatics "PooledThread" "Thread")


(JR.classPackage "PooledThread" "org.allbinary.thread")

