;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.emulator.swt

(defclass SWTProcessor (JObject)
  ((f_runnable :initform nil)))

(defvar SWTProcessor.jcell_instance :jnone)
(defun SWTProcessor.jstatic_instance ()
  (when (eq SWTProcessor.jcell_instance :jnone) (setq SWTProcessor.jcell_instance nil) (setq SWTProcessor.jcell_instance (SWTProcessor.jnew_0)))
  SWTProcessor.jcell_instance)
(defun SWTProcessor.jset_instance (value) (setq SWTProcessor.jcell_instance value))
(gv-define-simple-setter SWTProcessor.jstatic_instance SWTProcessor.jset_instance)

    
(defun SWTProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SWTProcessor.jstatic_instance)))))

    
(defun SWTProcessor.jnew_0 ()
  (let ((this (make-instance 'SWTProcessor)))
    (SWTProcessor.jinit_0 this)
    this))

(defun SWTProcessor.jinit_0 (this)
    (setf (slot-value this 'f_runnable) (NullRunnable.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this SWTProcessor) l_display)
  (let ()
    (cl-block jreturn
        (jm_sleep_0 l_display))))


(JR.classPackage "SWTProcessor" "org.allbinary.emulator.swt")

