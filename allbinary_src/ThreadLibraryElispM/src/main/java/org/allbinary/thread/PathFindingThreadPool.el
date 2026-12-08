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
(defclass PathFindingThreadPool (ThreadPool)
  ())

(defvar PathFindingThreadPool.jcell_instance :jnone)
(defun PathFindingThreadPool.jstatic_instance ()
  (when (eq PathFindingThreadPool.jcell_instance :jnone) (setq PathFindingThreadPool.jcell_instance nil) (setq PathFindingThreadPool.jcell_instance (PathFindingThreadPool.jnew_3 "PathFinding" 1 1)))
  PathFindingThreadPool.jcell_instance)
(defun PathFindingThreadPool.jset_instance (value) (setq PathFindingThreadPool.jcell_instance value))
(gv-define-simple-setter PathFindingThreadPool.jstatic_instance PathFindingThreadPool.jset_instance)

    
(defun PathFindingThreadPool.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PathFindingThreadPool.jstatic_instance)))))

    
(defun PathFindingThreadPool.jnew_3 (l_poolName l_numThreads l_priority)
  (let ((this (make-instance 'PathFindingThreadPool)))
    (PathFindingThreadPool.jinit_3 this l_poolName l_numThreads l_priority)
    this))

(defun PathFindingThreadPool.jinit_3 (this l_poolName l_numThreads l_priority)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ThreadPool" 3 this l_poolName l_numThreads (ThreadPool.jstatic_NORMAL_PRIORITY)) nil)))
  this)

    
(unless (fboundp 'jm_runTaskWithPriority_1) (cl-defgeneric jm_runTaskWithPriority_1 (this p1)))
(cl-defmethod jm_runTaskWithPriority_1 ((this PathFindingThreadPool) l_task)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ThreadPool) (function jm_runTaskWithPriority_1) this l_task))))

    
(unless (fboundp 'jm_runTask_1) (cl-defgeneric jm_runTask_1 (this p1)))
(cl-defmethod jm_runTask_1 ((this PathFindingThreadPool) l_task)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ThreadPool) (function jm_runTask_1) this l_task))))

    
(unless (fboundp 'jm_startTask_1) (cl-defgeneric jm_startTask_1 (this p1)))
(cl-defmethod jm_startTask_1 ((this PathFindingThreadPool) l_task)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_completedTask_1) (cl-defgeneric jm_completedTask_1 (this p1)))
(cl-defmethod jm_completedTask_1 ((this PathFindingThreadPool) l_task)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "PathFindingThreadPool" "ThreadPool")


(JR.classPackage "PathFindingThreadPool" "org.allbinary.thread")

