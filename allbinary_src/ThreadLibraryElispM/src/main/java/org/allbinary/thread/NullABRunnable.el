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

(defclass NullABRunnable (ABRunnable)
  ())

(defvar NullABRunnable.jcell_instance :jnone)
(defun NullABRunnable.jstatic_instance ()
  (when (eq NullABRunnable.jcell_instance :jnone) (setq NullABRunnable.jcell_instance nil) (setq NullABRunnable.jcell_instance (NullABRunnable.jnew_0)))
  NullABRunnable.jcell_instance)
(defun NullABRunnable.jset_instance (value) (setq NullABRunnable.jcell_instance value))
(gv-define-simple-setter NullABRunnable.jstatic_instance NullABRunnable.jset_instance)

(defun NullABRunnable.jnew_0 ()
  (let ((this (make-instance 'NullABRunnable)))
    (NullABRunnable.jinit_0 this)
    this))

(defun NullABRunnable.jinit_0 (this)
  (JR.superInit "ABRunnable" 0 this)
  this)

    
(defun NullABRunnable.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullABRunnable.jstatic_instance)))))

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this NullABRunnable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "NullABRunnable" "ABRunnable")


(JR.classPackage "NullABRunnable" "org.allbinary.thread")

