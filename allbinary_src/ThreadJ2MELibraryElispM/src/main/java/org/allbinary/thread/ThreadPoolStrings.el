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
;;;; package org.allbinary.thread

(defclass ThreadPoolStrings (JObject)
  ((f_ADD_TASK :initform nil)
   (f_START_TASK :initform nil)
   (f_COMPLETE_TASK :initform nil)))

(defvar ThreadPoolStrings.jcell_instance :jnone)
(defun ThreadPoolStrings.jstatic_instance ()
  (when (eq ThreadPoolStrings.jcell_instance :jnone) (setq ThreadPoolStrings.jcell_instance nil) (setq ThreadPoolStrings.jcell_instance (ThreadPoolStrings.jnew_0)))
  ThreadPoolStrings.jcell_instance)
(defun ThreadPoolStrings.jset_instance (value) (setq ThreadPoolStrings.jcell_instance value))
(gv-define-simple-setter ThreadPoolStrings.jstatic_instance ThreadPoolStrings.jset_instance)

(defun ThreadPoolStrings.jnew_0 ()
  (let ((this (make-instance 'ThreadPoolStrings)))
    (ThreadPoolStrings.jinit_0 this)
    this))

(defun ThreadPoolStrings.jinit_0 (this)
    (setf (slot-value this 'f_ADD_TASK) "addTask")
    (setf (slot-value this 'f_START_TASK) "Started Task: ")
    (setf (slot-value this 'f_COMPLETE_TASK) "Completed Task: ")
  this)

    
(defun ThreadPoolStrings.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ThreadPoolStrings.jstatic_instance)))))


(JR.classPackage "ThreadPoolStrings" "org.allbinary.thread")

