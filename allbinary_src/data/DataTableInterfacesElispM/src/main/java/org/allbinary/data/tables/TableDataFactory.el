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
;;;; package org.allbinary.data.tables

(defclass TableDataFactory (JObject)
  ((f_INTEGER_MAX_VALUE_STRING :initform nil)
   (f_ZERO_STRING :initform nil)))

(defvar TableDataFactory.jcell_instance :jnone)
(defun TableDataFactory.jstatic_instance ()
  (when (eq TableDataFactory.jcell_instance :jnone) (setq TableDataFactory.jcell_instance nil) (setq TableDataFactory.jcell_instance (TableDataFactory.jnew_0)))
  TableDataFactory.jcell_instance)
(defun TableDataFactory.jset_instance (value) (setq TableDataFactory.jcell_instance value))
(gv-define-simple-setter TableDataFactory.jstatic_instance TableDataFactory.jset_instance)

(defun TableDataFactory.jnew_0 ()
  (let ((this (make-instance 'TableDataFactory)))
    (TableDataFactory.jinit_0 this)
    this))

(defun TableDataFactory.jinit_0 (this)
    (setf (slot-value this 'f_INTEGER_MAX_VALUE_STRING) (JR.str (Integer.jstatic_MAX_VALUE)))
    (setf (slot-value this 'f_ZERO_STRING) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO))
  this)

    
(defun TableDataFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TableDataFactory.jstatic_instance)))))


(JR.classPackage "TableDataFactory" "org.allbinary.data.tables")

