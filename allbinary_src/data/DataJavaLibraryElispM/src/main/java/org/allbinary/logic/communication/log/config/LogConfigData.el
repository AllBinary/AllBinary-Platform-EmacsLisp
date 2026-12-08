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

(defclass LogConfigData (JObject)
  ((f_NAME :initform nil)
   (f_DESCRIPTION :initform nil)
   (f_FILE :initform nil)))

(defvar LogConfigData.jcell_instance :jnone)
(defun LogConfigData.jstatic_instance ()
  (when (eq LogConfigData.jcell_instance :jnone) (setq LogConfigData.jcell_instance nil) (setq LogConfigData.jcell_instance (LogConfigData.jnew_0)))
  LogConfigData.jcell_instance)
(defun LogConfigData.jset_instance (value) (setq LogConfigData.jcell_instance value))
(gv-define-simple-setter LogConfigData.jstatic_instance LogConfigData.jset_instance)

    
(defun LogConfigData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LogConfigData.jstatic_instance)))))

    
(defun LogConfigData.jnew_0 ()
  (let ((this (make-instance 'LogConfigData)))
    (LogConfigData.jinit_0 this)
    this))

(defun LogConfigData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "LOG_CONFIG_NAME")
    (setf (slot-value this 'f_DESCRIPTION) "LOG_CONFIG_DESCRIPTION")
    (setf (slot-value this 'f_FILE) "LOG_CONFIG_FILE")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "LogConfigData" "org.allbinary.logic.communication.log.config")

