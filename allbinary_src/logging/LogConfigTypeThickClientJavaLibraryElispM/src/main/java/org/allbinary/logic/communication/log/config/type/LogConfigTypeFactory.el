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
;;;; package org.allbinary.logic.communication.log.config.type

(defclass LogConfigTypeFactory (JObject)
  ((f_NO_DESCRIPTION :initform nil)
   (f_OS :initform nil)
   (f_FACTORYERROR :initform nil)
   (f_FILE :initform nil)
   (f_FILEERROR :initform nil)
   (f_IDLOGGING :initform nil)
   (f_REPLACE :initform nil)
   (f_REPLACE_INFO :initform nil)
   (f_REPLACEERROR :initform nil)))

(defvar LogConfigTypeFactory.jcell_instance :jnone)
(defun LogConfigTypeFactory.jstatic_instance ()
  (when (eq LogConfigTypeFactory.jcell_instance :jnone) (setq LogConfigTypeFactory.jcell_instance nil) (setq LogConfigTypeFactory.jcell_instance (LogConfigTypeFactory.jnew_0)))
  LogConfigTypeFactory.jcell_instance)
(defun LogConfigTypeFactory.jset_instance (value) (setq LogConfigTypeFactory.jcell_instance value))
(gv-define-simple-setter LogConfigTypeFactory.jstatic_instance LogConfigTypeFactory.jset_instance)

    
(defun LogConfigTypeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LogConfigTypeFactory.jstatic_instance)))))

    
(defun LogConfigTypeFactory.jnew_0 ()
  (let ((this (make-instance 'LogConfigTypeFactory)))
    (LogConfigTypeFactory.jinit_0 this)
    this))

(defun LogConfigTypeFactory.jinit_0 (this)
    (setf (slot-value this 'f_NO_DESCRIPTION) "No Description")
    (setf (slot-value this 'f_OS) (LogConfigType.jnew_2 "Operating System" (JR.lexicalField this 'f_NO_DESCRIPTION)))
    (setf (slot-value this 'f_FACTORYERROR) (LogConfigType.jnew_2 "Factory Error" (JR.lexicalField this 'f_NO_DESCRIPTION)))
    (setf (slot-value this 'f_FILE) (LogConfigType.jnew_2 "File" (JR.lexicalField this 'f_NO_DESCRIPTION)))
    (setf (slot-value this 'f_FILEERROR) (LogConfigType.jnew_2 "File Error" (JR.lexicalField this 'f_NO_DESCRIPTION)))
    (setf (slot-value this 'f_IDLOGGING) (LogConfigType.jnew_2 "ID Logging" (JR.lexicalField this 'f_NO_DESCRIPTION)))
    (setf (slot-value this 'f_REPLACE) (LogConfigType.jnew_2 "Replace" (JR.lexicalField this 'f_NO_DESCRIPTION)))
    (setf (slot-value this 'f_REPLACE_INFO) (LogConfigType.jnew_2 "Replace Info" (JR.lexicalField this 'f_NO_DESCRIPTION)))
    (setf (slot-value this 'f_REPLACEERROR) (LogConfigType.jnew_2 "Replace Error" (JR.lexicalField this 'f_NO_DESCRIPTION)))
  (let ()
    (cl-block jreturn
        (jm_add_1 (LogConfigTypes.jstatic_LOGGING) (JR.lexicalField this 'f_OS))
        (jm_add_1 (LogConfigTypes.jstatic_LOGGING) (JR.lexicalField this 'f_FACTORYERROR))))
  this)


(JR.classPackage "LogConfigTypeFactory" "org.allbinary.logic.communication.log.config.type")

