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

(defclass NullThread (JObject)
  ())

(defvar NullThread.jcell_NULL_THREAD :jnone)
(defun NullThread.jstatic_NULL_THREAD ()
  (when (eq NullThread.jcell_NULL_THREAD :jnone) (setq NullThread.jcell_NULL_THREAD nil) (setq NullThread.jcell_NULL_THREAD (Thread.jnew_2 (NullRunnable.jm_getInstance_0) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
  NullThread.jcell_NULL_THREAD)
(defun NullThread.jset_NULL_THREAD (value) (setq NullThread.jcell_NULL_THREAD value))
(gv-define-simple-setter NullThread.jstatic_NULL_THREAD NullThread.jset_NULL_THREAD)

(defun NullThread.jnew_0 ()
  (let ((this (make-instance 'NullThread)))
    (NullThread.jinit_0 this)
    this))

(defun NullThread.jinit_0 (this)
  this)


(JR.classPackage "NullThread" "org.allbinary.thread")

