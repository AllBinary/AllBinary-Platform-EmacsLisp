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
;;;; package org.allbinary.game.configuration.persistance

(defclass NullRecordStore (RecordStore)
  ())

(defvar NullRecordStore.jcell_NULL_RECORD_STORE :jnone)
(defun NullRecordStore.jstatic_NULL_RECORD_STORE ()
  (when (eq NullRecordStore.jcell_NULL_RECORD_STORE :jnone) (setq NullRecordStore.jcell_NULL_RECORD_STORE nil) (setq NullRecordStore.jcell_NULL_RECORD_STORE (NullRecordStore.jnew_0)))
  NullRecordStore.jcell_NULL_RECORD_STORE)
(defun NullRecordStore.jset_NULL_RECORD_STORE (value) (setq NullRecordStore.jcell_NULL_RECORD_STORE value))
(gv-define-simple-setter NullRecordStore.jstatic_NULL_RECORD_STORE NullRecordStore.jset_NULL_RECORD_STORE)

(defun NullRecordStore.jnew_0 ()
  (let ((this (make-instance 'NullRecordStore)))
    (NullRecordStore.jinit_0 this)
    this))

(defun NullRecordStore.jinit_0 (this)
  (JR.superInit "RecordStore" 0 this)
  this)
(JR.inheritStatics "NullRecordStore" "RecordStore")


(JR.classPackage "NullRecordStore" "org.allbinary.game.configuration.persistance")

