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
(defclass ImageThreadPool (ThreadPool)
  ((f_logUtil :initform nil)))

(defvar ImageThreadPool.jcell_instance :jnone)
(defun ImageThreadPool.jstatic_instance ()
  (when (eq ImageThreadPool.jcell_instance :jnone) (setq ImageThreadPool.jcell_instance nil) (setq ImageThreadPool.jcell_instance (ImageThreadPool.jnew_3 "ImageLoader" 1 (ThreadPool.jstatic_NORMAL_PRIORITY))))
  ImageThreadPool.jcell_instance)
(defun ImageThreadPool.jset_instance (value) (setq ImageThreadPool.jcell_instance value))
(gv-define-simple-setter ImageThreadPool.jstatic_instance ImageThreadPool.jset_instance)

    
(defun ImageThreadPool.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageThreadPool.jstatic_instance)))))

    
(defun ImageThreadPool.jnew_3 (l_poolName l_numThreads l_priority)
  (let ((this (make-instance 'ImageThreadPool)))
    (ImageThreadPool.jinit_3 this l_poolName l_numThreads l_priority)
    this))

(defun ImageThreadPool.jinit_3 (this l_poolName l_numThreads l_priority)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ThreadPool" 3 this l_poolName l_numThreads l_priority)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_runTask_1) (cl-defgeneric jm_runTask_1 (this p1)))
(cl-defmethod jm_runTask_1 ((this ImageThreadPool) l_task)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ThreadPool) (function jm_runTask_1) this l_task))))

    
(unless (fboundp 'jm_startTask_1) (cl-defgeneric jm_startTask_1 (this p1)))
(cl-defmethod jm_startTask_1 ((this ImageThreadPool) l_task)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_completedTask_1) (cl-defgeneric jm_completedTask_1 (this p1)))
(cl-defmethod jm_completedTask_1 ((this ImageThreadPool) l_task)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "ImageThreadPool" "ThreadPool")


(JR.classPackage "ImageThreadPool" "org.allbinary.thread")

