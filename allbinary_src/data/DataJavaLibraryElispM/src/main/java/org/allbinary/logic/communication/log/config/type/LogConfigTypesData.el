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

(defclass LogConfigTypesData (JObject)
  ((f_NAME :initform nil)
   (f_DESCRIPTION :initform nil)))

(defvar LogConfigTypesData.jcell_instance :jnone)
(defun LogConfigTypesData.jstatic_instance ()
  (when (eq LogConfigTypesData.jcell_instance :jnone) (setq LogConfigTypesData.jcell_instance nil) (setq LogConfigTypesData.jcell_instance (LogConfigTypesData.jnew_0)))
  LogConfigTypesData.jcell_instance)
(defun LogConfigTypesData.jset_instance (value) (setq LogConfigTypesData.jcell_instance value))
(gv-define-simple-setter LogConfigTypesData.jstatic_instance LogConfigTypesData.jset_instance)

(defun LogConfigTypesData.jnew_0 ()
  (let ((this (make-instance 'LogConfigTypesData)))
    (LogConfigTypesData.jinit_0 this)
    this))

(defun LogConfigTypesData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "LOG_CONFIG_TYPES_NAME")
    (setf (slot-value this 'f_DESCRIPTION) "LOG_CONFIG_TYPES_DESCRIPTION")
  this)

    
(defun LogConfigTypesData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LogConfigTypesData.jstatic_instance)))))


(JR.classPackage "LogConfigTypesData" "org.allbinary.logic.communication.log.config.type")

