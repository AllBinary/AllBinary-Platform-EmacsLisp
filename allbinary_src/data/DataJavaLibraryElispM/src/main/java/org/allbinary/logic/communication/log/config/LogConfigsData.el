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
;;;; package org.allbinary.logic.communication.log.config

(defclass LogConfigsData (JObject)
  ((f_NAME :initform nil)))

(defvar LogConfigsData.jcell_instance :jnone)
(defun LogConfigsData.jstatic_instance ()
  (when (eq LogConfigsData.jcell_instance :jnone) (setq LogConfigsData.jcell_instance nil) (setq LogConfigsData.jcell_instance (LogConfigsData.jnew_0)))
  LogConfigsData.jcell_instance)
(defun LogConfigsData.jset_instance (value) (setq LogConfigsData.jcell_instance value))
(gv-define-simple-setter LogConfigsData.jstatic_instance LogConfigsData.jset_instance)

(defun LogConfigsData.jnew_0 ()
  (let ((this (make-instance 'LogConfigsData)))
    (LogConfigsData.jinit_0 this)
    this))

(defun LogConfigsData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "LOG_CONFIGS_NAME")
  this)

    
(defun LogConfigsData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LogConfigsData.jstatic_instance)))))


(JR.classPackage "LogConfigsData" "org.allbinary.logic.communication.log.config")

