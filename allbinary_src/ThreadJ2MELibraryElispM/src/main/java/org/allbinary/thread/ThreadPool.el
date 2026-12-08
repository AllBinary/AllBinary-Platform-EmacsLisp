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

(defclass ThreadPool (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_NULL_RUNNABLE :initform nil)
   (f_threadPoolStrings :initform nil)
   (f_threadObjectUtil :initform nil)
   (f_poolName :initform nil)
   (f_priority :initform 0)
   (f_isAlive :initform nil)
   (f_taskQueue :initform nil)
   (f_threadID :initform 0)
   (f_numThreads :initform 0)
   (f_runningTask :initform nil)))

(defvar ThreadPool.jcell_ROOT_NAME :jnone)
(defun ThreadPool.jstatic_ROOT_NAME ()
  (when (eq ThreadPool.jcell_ROOT_NAME :jnone) (setq ThreadPool.jcell_ROOT_NAME nil) (setq ThreadPool.jcell_ROOT_NAME "-PooledThread-"))
  ThreadPool.jcell_ROOT_NAME)
(defun ThreadPool.jset_ROOT_NAME (value) (setq ThreadPool.jcell_ROOT_NAME value))
(gv-define-simple-setter ThreadPool.jstatic_ROOT_NAME ThreadPool.jset_ROOT_NAME)

(defvar ThreadPool.jcell_NORMAL_PRIORITY :jnone)
(defun ThreadPool.jstatic_NORMAL_PRIORITY ()
  (when (eq ThreadPool.jcell_NORMAL_PRIORITY :jnone) (setq ThreadPool.jcell_NORMAL_PRIORITY 0) (setq ThreadPool.jcell_NORMAL_PRIORITY (Thread.jstatic_NORM_PRIORITY)))
  ThreadPool.jcell_NORMAL_PRIORITY)
(defun ThreadPool.jset_NORMAL_PRIORITY (value) (setq ThreadPool.jcell_NORMAL_PRIORITY value))
(gv-define-simple-setter ThreadPool.jstatic_NORMAL_PRIORITY ThreadPool.jset_NORMAL_PRIORITY)

    
(defun ThreadPool.jnew_3 (l_poolName l_numThreads l_priority)
  (let ((this (make-instance 'ThreadPool)))
    (ThreadPool.jinit_3 this l_poolName l_numThreads l_priority)
    this))

(defun ThreadPool.jinit_3 (this l_poolName l_numThreads l_priority)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_NULL_RUNNABLE) (NullRunnable.jm_getInstance_0))
    (setf (slot-value this 'f_threadPoolStrings) (ThreadPoolStrings.jm_getInstance_0))
    (setf (slot-value this 'f_threadObjectUtil) (ThreadObjectUtil.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_isAlive) nil)
    (setf (slot-value this 'f_taskQueue) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_poolName) l_poolName)
        (setf (JR.lexicalField this 'f_priority) l_priority)
        (setf (JR.lexicalField this 'f_numThreads) l_numThreads)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this ThreadPool))
  (let (l_pooledThread l_i)
    (cl-block jreturn
        (if (not (JR.lexicalField this 'f_isAlive))
            (progn
            (setf (JR.lexicalField this 'f_isAlive) t)
            (setf (JR.lexicalField this 'f_taskQueue) (BasicArrayListD.jnew_0))
            (setf l_pooledThread nil)
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i (JR.lexicalField this 'f_numThreads))
                    (cl-block jcontinue
                (setf l_pooledThread (PooledThread.jnew_1 this))
                (jm_setPriority_1 l_pooledThread (JR.lexicalField this 'f_priority))
                (jm_start_0 l_pooledThread))
                    (setf l_i (JR.i32 (+ l_i 1)))))))))))

    
(unless (fboundp 'jm_runAPriorityTask_0) (cl-defgeneric jm_runAPriorityTask_0 (this)))
(cl-defmethod jm_runAPriorityTask_0 ((this ThreadPool))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_runTaskWithPriority_1) (cl-defgeneric jm_runTaskWithPriority_1 (this p1)))
(cl-defmethod jm_runTaskWithPriority_1 ((this ThreadPool) l_task)
  (let (l_size l_runnable l_lowerPriorityRunnable l_index)
    (cl-block jreturn
        (JR.withMonitor (this)
            (if (not (JR.lexicalField this 'f_isAlive))
                (progn
                (jm_init_0 this)))
            (if (not (null l_task))
                (progn
                (setf l_size (jm_size_0 (JR.lexicalField this 'f_taskQueue)))
                (setf l_runnable nil)
                (setf l_lowerPriorityRunnable (slot-value (JR.lexicalField this 'f_threadObjectUtil) 'f_NULL_PRIORITY_RUNNABLE))
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index l_size)
                        (cl-block jcontinue
                    (setf l_runnable (jm_get_1 (JR.lexicalField this 'f_taskQueue) l_index))
                    (if (> (jm_getPriority_0 l_runnable) (jm_getPriority_0 l_task))
                        (progn
                        (setf l_lowerPriorityRunnable l_runnable)
                        (cl-return-from jbreak))))
                        (setf l_index (JR.i32 (+ l_index 1))))))
                (if (eq l_lowerPriorityRunnable (slot-value (JR.lexicalField this 'f_threadObjectUtil) 'f_NULL_PRIORITY_RUNNABLE))
                    (progn
                    (jm_add_1 (JR.lexicalField this 'f_taskQueue) l_task))
                    (progn
                    (setf l_index (jm_indexOf_1 (JR.lexicalField this 'f_taskQueue) l_lowerPriorityRunnable))
                    (jm_addAt_2 (JR.lexicalField this 'f_taskQueue) l_index l_task)))
                (jm_notify_0 this)))))))

    
(unless (fboundp 'jm_runTask_1) (cl-defgeneric jm_runTask_1 (this p1)))
(cl-defmethod jm_runTask_1 ((this ThreadPool) l_task)
  (let ()
    (cl-block jreturn
        (JR.withMonitor (this)
            (if (not (JR.lexicalField this 'f_isAlive))
                (progn
                (jm_init_0 this)))
            (if (not (null l_task))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_taskQueue) l_task)
                (jm_notify_0 this)))))))

    
(unless (fboundp 'jm_getTask_0) (cl-defgeneric jm_getTask_0 (this)))
(cl-defmethod jm_getTask_0 ((this ThreadPool))
  (let (l_runnable)
    (cl-block jreturn
        (JR.withMonitor (this)
            (cl-block jbreak (while (= (jm_size_0 (JR.lexicalField this 'f_taskQueue)) 0)
                    (cl-block jcontinue
                (if (not (JR.lexicalField this 'f_isAlive))
                    (progn
                    (cl-return-from jreturn (JR.lexicalField this 'f_NULL_RUNNABLE))))
                (jm_wait_0 this))))
            (setf l_runnable (jm_removeAt_1 (JR.lexicalField this 'f_taskQueue) 0))
            (cl-return-from jreturn l_runnable)))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this ThreadPool))
  (let ()
    (cl-block jreturn
        (JR.withMonitor (this)
            (if (JR.lexicalField this 'f_isAlive)
                (progn
                (jm_clear_0 (JR.lexicalField this 'f_taskQueue))))))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this ThreadPool))
  (let ()
    (cl-block jreturn
        (JR.withMonitor (this)
            (if (JR.lexicalField this 'f_isAlive)
                (progn
                (setf (JR.lexicalField this 'f_isAlive) nil)
                (jm_clear_0 (JR.lexicalField this 'f_taskQueue))))))))

    
(unless (fboundp 'jm_join_0) (cl-defgeneric jm_join_0 (this)))
(cl-defmethod jm_join_0 ((this ThreadPool))
  (let ()
    (cl-block jreturn
        (JR.withMonitor (this)
            (setf (JR.lexicalField this 'f_isAlive) nil)
            (jm_clear_0 (JR.lexicalField this 'f_taskQueue))
            (jm_notifyAll_0 this)))))

    
(unless (fboundp 'jm_isBusy_0) (cl-defgeneric jm_isBusy_0 (this)))
(cl-defmethod jm_isBusy_0 ((this ThreadPool))
  (let ()
    (cl-block jreturn
        (if (not (JR.lexicalField this 'f_isAlive))
            (progn
            (cl-return-from jreturn nil)))
        (if (> (jm_size_0 (JR.lexicalField this 'f_taskQueue)) 0)
            (progn
            (cl-return-from jreturn t)))
        (if (JR.lexicalField this 'f_runningTask)
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_threadStarted_0) (cl-defgeneric jm_threadStarted_0 (this)))
(cl-defmethod jm_threadStarted_0 ((this ThreadPool))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_threadStopped_0) (cl-defgeneric jm_threadStopped_0 (this)))
(cl-defmethod jm_threadStopped_0 ((this ThreadPool))
  (let ()
    (cl-block jreturn
        (if (= (JR.lexicalField this 'f_numThreads) 1)
            (progn
            (setf (JR.lexicalField this 'f_isAlive) nil)
            (jm_clear_0 (JR.lexicalField this 'f_taskQueue)))))))

    
(unless (fboundp 'jm_startTask_1) (cl-defgeneric jm_startTask_1 (this p1)))
(cl-defmethod jm_startTask_1 ((this ThreadPool) l_task)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_completedTask_1) (cl-defgeneric jm_completedTask_1 (this p1)))
(cl-defmethod jm_completedTask_1 ((this ThreadPool) l_task)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_createName_0) (cl-defgeneric jm_createName_0 (this)))
(cl-defmethod jm_createName_0 ((this ThreadPool))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_poolName)) (ThreadPool.jstatic_ROOT_NAME)) (prog1 (JR.lexicalField this 'f_threadID) (setf (JR.lexicalField this 'f_threadID) (JR.i32 (+ (JR.lexicalField this 'f_threadID) 1))))))))))


(JR.classPackage "ThreadPool" "org.allbinary.thread")

