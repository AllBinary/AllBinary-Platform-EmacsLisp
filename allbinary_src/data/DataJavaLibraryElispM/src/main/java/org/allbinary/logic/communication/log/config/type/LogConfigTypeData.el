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
;;;; package org.allbinary.logic.communication.log.config.type

(defclass LogConfigTypeData (JObject)
  ((f_NAME :initform nil)
   (f_DESCRIPTION :initform nil)))

(defvar LogConfigTypeData.jcell_instance :jnone)
(defun LogConfigTypeData.jstatic_instance ()
  (when (eq LogConfigTypeData.jcell_instance :jnone) (setq LogConfigTypeData.jcell_instance nil) (setq LogConfigTypeData.jcell_instance (LogConfigTypeData.jnew_0)))
  LogConfigTypeData.jcell_instance)
(defun LogConfigTypeData.jset_instance (value) (setq LogConfigTypeData.jcell_instance value))
(gv-define-simple-setter LogConfigTypeData.jstatic_instance LogConfigTypeData.jset_instance)

    
(defun LogConfigTypeData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LogConfigTypeData.jstatic_instance)))))

    
(defun LogConfigTypeData.jnew_0 ()
  (let ((this (make-instance 'LogConfigTypeData)))
    (LogConfigTypeData.jinit_0 this)
    this))

(defun LogConfigTypeData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "LOG_CONFIG_TYPE_NAME")
    (setf (slot-value this 'f_DESCRIPTION) "LOG_CONFIG_TYPE_DESCRIPTION")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "LogConfigTypeData" "org.allbinary.logic.communication.log.config.type")

