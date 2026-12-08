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
;;;; package org.allbinary.business.entry

(defclass EntryData (JObject)
  ((f_ID :initform nil)
   (f_ENCRYPTION :initform nil)
   (f_TIMECREATED :initform nil)
   (f_LASTMODIFIED :initform nil)
   (f_DEFAULT :initform nil)
   (f_SPECIAL :initform nil)
   (f_ENABLE :initform nil)
   (f_YES :initform nil)
   (f_NO :initform nil)))

(defvar EntryData.jcell_instance :jnone)
(defun EntryData.jstatic_instance ()
  (when (eq EntryData.jcell_instance :jnone) (setq EntryData.jcell_instance nil) (setq EntryData.jcell_instance (EntryData.jnew_0)))
  EntryData.jcell_instance)
(defun EntryData.jset_instance (value) (setq EntryData.jcell_instance value))
(gv-define-simple-setter EntryData.jstatic_instance EntryData.jset_instance)

    
(defun EntryData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (EntryData.jstatic_instance)))))

    
(defun EntryData.jnew_0 ()
  (let ((this (make-instance 'EntryData)))
    (EntryData.jinit_0 this)
    this))

(defun EntryData.jinit_0 (this)
    (setf (slot-value this 'f_ID) "ENTRY_ID")
    (setf (slot-value this 'f_ENCRYPTION) "ENTRY_ENCRYPTION")
    (setf (slot-value this 'f_TIMECREATED) "ENTRY_TIMECREATED")
    (setf (slot-value this 'f_LASTMODIFIED) "ENTRY_LASTMODIFIED")
    (setf (slot-value this 'f_DEFAULT) "ENTRY_DEFAULT")
    (setf (slot-value this 'f_SPECIAL) "ENTRY_SPECIAL")
    (setf (slot-value this 'f_ENABLE) "ENTRY_ENABLE")
    (setf (slot-value this 'f_YES) "Yes")
    (setf (slot-value this 'f_NO) "No")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "EntryData" "org.allbinary.business.entry")

