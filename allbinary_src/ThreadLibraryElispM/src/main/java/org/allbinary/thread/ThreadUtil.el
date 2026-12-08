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

(defclass ThreadUtil (JObject)
  ((f_logUtil :initform nil)
   (f_JOIN :initform nil)))

(defvar ThreadUtil.jcell_instance :jnone)
(defun ThreadUtil.jstatic_instance ()
  (when (eq ThreadUtil.jcell_instance :jnone) (setq ThreadUtil.jcell_instance nil) (setq ThreadUtil.jcell_instance (ThreadUtil.jnew_0)))
  ThreadUtil.jcell_instance)
(defun ThreadUtil.jset_instance (value) (setq ThreadUtil.jcell_instance value))
(gv-define-simple-setter ThreadUtil.jstatic_instance ThreadUtil.jset_instance)

(defun ThreadUtil.jnew_0 ()
  (let ((this (make-instance 'ThreadUtil)))
    (ThreadUtil.jinit_0 this)
    this))

(defun ThreadUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_JOIN) "join")
  this)

    
(defun ThreadUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ThreadUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_isRunning_1) (cl-defgeneric jm_isRunning_1 (this p1)))
(cl-defmethod jm_isRunning_1 ((this ThreadUtil) l_thread)
  (let ()
    (cl-block jreturn
        (if (and (not (null l_thread)) (jm_isAlive_0 l_thread))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_join_1) (cl-defgeneric jm_join_1 (this p1)))
(cl-defmethod jm_join_1 ((this ThreadUtil) l_thread)
  (let ()
    (cl-block jreturn
        (if (jm_isRunning_1 (ThreadUtil.jm_getInstance_0) l_thread)
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Waiting for Thread To Join/End" this (JR.lexicalField this 'f_JOIN))
            (jm_join_0 l_thread))))))


(JR.classPackage "ThreadUtil" "org.allbinary.thread")

